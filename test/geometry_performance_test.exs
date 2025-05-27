defmodule Geo.PostGIS.GeometryPerformanceCastTest do
  use ExUnit.Case, async: true
  alias Geo.PostGIS.Geometry

  describe "Geometry.cast/1" do
    @tag :performance
    test "cast Geometry" do
      point_map = %{
        type: "Point",
        coordinates: [30.0, -90.0],
        crs: %{type: "name", properties: %{name: "EPSG:4326"}}
      }

      Benchee.run(
        %{
          "encode-decode point" => fn -> Geometry.cast(point_map) end,
          "key map point" => fn -> Geometry.cast_with_map(point_map) end
        },
        # seconds to prime BEAM & caches
        warmup: 3,
        # measurement phase per function
        time: 10,
        # enable memory stats (plugin)
        memory_time: 2,
        formatters: [
          {Benchee.Formatters.Console, extended_statistics: true}
        ]
      )
    end

    @tag :performance
    test "cast GeometryCollection encode/decode" do
      collection_map = %{
        type: "GeometryCollection",
        geometries: [
          %{
            type: "Point",
            coordinates: [30.0, -90.0]
          },
          %{
            type: "LineString",
            coordinates: [[30.0, -30.0], [90.0, -90.0]]
          }
        ],
        crs: %{type: "name", properties: %{name: "EPSG:4326"}}
      }

      Benchee.run(
        %{
          "encode-decode collection" => fn -> Geometry.cast(collection_map) end,
          "key map collection" => fn -> Geometry.cast_with_map(collection_map) end
        },
        # seconds to prime BEAM & caches
        warmup: 3,
        # measurement phase per function
        time: 10,
        # enable memory stats (plugin)
        memory_time: 2,
        formatters: [
          {Benchee.Formatters.Console, extended_statistics: true}
        ]
      )
    end
  end
end
