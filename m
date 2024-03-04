From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.3.1 -> 9.4.0
Date: Mon, 04 Mar 2024 11:22:25 +0000
Message-ID: <293113.c1976359144@nixpkgs.nixlore.dev>
In-Reply-To: <293113@nixpkgs.nixlore.dev>
References: <293113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293113#issuecomment-1976359144
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 293113` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- python311Packages.labelbox
- python311Packages.labelbox.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- t-rex

  9 packages failed to build:

- apacheHttpdPackages.mod_tile
- cloudcompare
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python312Packages.gdal
- python312Packages.wrf-python
- python312Packages.wrf-python.dist

  107 packages built:

- entwine
- gdal (python311Packages.gdal)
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
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresqlJitPackages.postgis (postgresql15JitPackages.postgis)
- postgresqlJitPackages.postgis.doc (postgresql15JitPackages.postgis.doc)
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- proj
- proj.dev
- python311Packages.basemap
- python311Packages.basemap.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.opensfm
- python311Packages.opensfm.dist
- python311Packages.owslib
- python311Packages.owslib.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pyproj
- python311Packages.pyproj.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python311Packages.wrf-python
- python311Packages.wrf-python.dist
- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.owslib
- python312Packages.owslib.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- pytrainer
- pytrainer.dist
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

# Logs

* python311Packages.rasterio
```
=========================== short test summary info ============================
FAILED tests/test_boundless_read.py::test_outer_boundless_pixel_fidelity - hypothesis.errors.Flaky: Hypothesis test_outer_boundless_pixel_fidelity(pat...
= 1 failed, 2058 passed, 6 skipped, 15 deselected, 14 xfailed, 8 xpassed, 295 warnings in 147.10s (0:02:27) =
/nix/store/3qnm3nwjajgqa771dmi2dnwxrw0kzq5m-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
```
* python312Packages.gdal
```
=========================== short test summary info ============================
FAILED gcore/vsiaz.py::test_vsiaz_fake_write - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
= 1 failed, 11696 passed, 1362 skipped, 6 deselected, 6 xfailed, 107 warnings in 334.93s (0:05:34) =
...60...70...80...90...100 - done.
```
