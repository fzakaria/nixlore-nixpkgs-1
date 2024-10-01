From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.4.1 -> 9.5.0
Date: Tue, 01 Oct 2024 12:49:20 +0000
Message-ID: <342101.c2385694455@nixpkgs.nixlore.dev>
In-Reply-To: <342101@nixpkgs.nixlore.dev>
References: <342101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342101#issuecomment-2385694455
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342101` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist

  72 packages failed to build:

- apacheHttpdPackages.mod_tile
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geodatasets
- python311Packages.geodatasets.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.geoparquet
- python311Packages.geoparquet.dist
- python311Packages.inequality
- python311Packages.inequality.dist
- python311Packages.libpysal
- python311Packages.libpysal.dist
- python311Packages.mapclassify
- python311Packages.mapclassify.dist
- python311Packages.momepy
- python311Packages.momepy.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python312Packages.wrf-python
- python312Packages.wrf-python.dist
- pytrainer
- pytrainer.dist
- t-rex

  119 packages built:

- cloudcompare
- entwine
- gdal (python312Packages.gdal)
- gdalMinimal
- gmt
- gnudatalanguage
- gplates
- grass
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- octavePackages.mapping
- octavePackages.octproj
- openorienteering-mapper
- osm2pgsql
- osmscout-server
- paraview
- pdal
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- postgresql12JitPackages.postgis
- postgresql12JitPackages.postgis.doc
- postgresql12Packages.postgis
- postgresql12Packages.postgis.doc
- postgresql13JitPackages.postgis
- postgresql13JitPackages.postgis.doc
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
- postgresql14JitPackages.postgis
- postgresql14JitPackages.postgis.doc
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- proj
- proj.dev
- python311Packages.basemap
- python311Packages.basemap.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.gdal
- python311Packages.labelbox
- python311Packages.labelbox.dist
- python311Packages.morecantile
- python311Packages.morecantile.dist
- python311Packages.opensfm
- python311Packages.opensfm.dist
- python311Packages.owslib
- python311Packages.owslib.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pyogrio
- python311Packages.pyogrio.dist
- python311Packages.pyproj
- python311Packages.pyproj.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python311Packages.wrf-python
- python311Packages.wrf-python.dist
- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.owslib
- python312Packages.owslib.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- spatialite_gui
- spatialite_tools
- sumo
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv
- xastir

postgis log
```
 after-create-script ./regress/hooks/hook-after-create.sql .. ok
 regress/core/affine .. ok in 53 ms
 regress/core/bestsrid ..2024-10-01 11:55:49.891 UTC [9446] ERROR:  Error in geography_bestsrid calling with infinite coordinate geographies
2024-10-01 11:55:49.891 UTC [9446] STATEMENT:  SELECT _ST_BestSRID(ST_Point('-infinity', 'infinity'));
2024-10-01 11:55:49.891 UTC [9446] ERROR:  Error in geography_bestsrid calling with infinite coordinate geographies
2024-10-01 11:55:49.891 UTC [9446] CONTEXT:  SQL function "st_intersection" statement 1
2024-10-01 11:55:49.891 UTC [9446] STATEMENT:  SELECT '#5347', ST_Intersection('0102000020E610000005000000000000000000F07F000000000000F07F000000000000F07F000000000000F07F000000000000F07F000000000000F07F000000000000F07F000000000000F07F000000000000F07F000000000000F07F'::geography,
                               '0101000020E6100000000000000000F07F000000000000F07F'::geography);
 ok in 36 ms
 regress/core/binary .. ok in 459 ms
 regress/core/boundary .. ok in 13 ms
 regress/core/chaikin ..2024-10-01 11:55:50.445 UTC [9479] ERROR:  Number of iterations must be between 1 and 5 : LWGEOM_ChaikinSmoothing
2024-10-01 11:55:50.445 UTC [9479] STATEMENT:  SELECT '2', ST_astext(ST_ChaikinSmoothing('LINESTRING(0 0, 8 8, 0 16)',10));
2024-10-01 11:55:50.445 UTC [9479] ERROR:  Number of iterations must be between 1 and 5 : LWGEOM_ChaikinSmoothing
2024-10-01 11:55:50.445 UTC [9479] STATEMENT:  SELECT '3', ST_astext(ST_ChaikinSmoothing('LINESTRING(0 0, 8 8, 0 16)',0));
 ok in 34 ms
```
