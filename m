From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] geos: 3.11.2 -> 3.12.1
Date: Thu, 07 Dec 2023 01:36:05 +0000
Message-ID: <268130.c1843994567@nixpkgs.nixlore.dev>
In-Reply-To: <268130@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130#issuecomment-1843994567
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs-review pr --build-args "--max-jobs 2 --cores 8"  --skip-package-regex '.*rlax.*' --skip-package-regex '.*bsuite.*' --skip-package-regex '.*opensfm.*' --skip-package-regex '.*plotine.*'     --post-result 268130
```
Result of `nixpkgs-review pr 268130` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python310Packages.worldengine
- python310Packages.worldengine.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- t-rex

  8 packages failed to build:

- python310Packages.plotnine
- python310Packages.plotnine.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.qcodes
- python311Packages.qcodes-contrib-drivers
- python311Packages.qcodes-contrib-drivers.dist
- python311Packages.qcodes.dist

  215 packages built:

- apacheHttpdPackages.mod_tile
- cloudcompare
- cura
- easyocr (python311Packages.easyocr)
- easyocr.dist (python311Packages.easyocr.dist)
- entwine
- gdal (python311Packages.gdal)
- gdalMinimal
- geos
- geos311
- gmt
- gplates
- grass
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- librasterlite2
- librttopo
- librttopo.dev
- libspatialite
- libspatialite.dev
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- moonraker
- mysql-workbench
- octavePackages.mapping
- openorienteering-mapper
- osm2pgsql
- osmscout-server
- paraview
- pdal
- perl536Packages.Tirex
- perl536Packages.Tirex.devdoc
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgcli (python311Packages.pgcli)
- pgcli.dist (python311Packages.pgcli.dist)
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
- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.asf-search
- python310Packages.asf-search.dist
- python310Packages.basemap
- python310Packages.basemap.dist
- python310Packages.cartopy
- python310Packages.cartopy.dist
- python310Packages.cf-xarray
- python310Packages.cf-xarray.dist
- python310Packages.django-bootstrap4
- python310Packages.django-bootstrap4.dist
- python310Packages.easyocr
- python310Packages.easyocr.dist
- python310Packages.fiona
- python310Packages.fiona.dist
- python310Packages.flask-admin
- python310Packages.flask-admin.dist
- python310Packages.folium
- python310Packages.folium.dist
- python310Packages.gdal
- python310Packages.geoalchemy2
- python310Packages.geoalchemy2.dist
- python310Packages.geopandas
- python310Packages.geopandas.dist
- python310Packages.glueviz
- python310Packages.glueviz.dist
- python310Packages.labelbox
- python310Packages.labelbox.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.owslib
- python310Packages.owslib.dist
- python310Packages.pgcli
- python310Packages.pgcli.dist
- python310Packages.pgspecial
- python310Packages.pgspecial.dist
- python310Packages.pgvector
- python310Packages.pgvector.dist
- python310Packages.preprocess-cancellation
- python310Packages.preprocess-cancellation.dist
- python310Packages.psycopg
- python310Packages.psycopg.dist
- python310Packages.psycopg.doc
- python310Packages.pvextractor
- python310Packages.pvextractor.dist
- python310Packages.pygmt
- python310Packages.pygmt.dist
- python310Packages.pyosmium
- python310Packages.pyosmium.dist
- python310Packages.pyproj
- python310Packages.pyproj.dist
- python310Packages.pytest-postgresql
- python310Packages.pytest-postgresql.dist
- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python310Packages.qcodes
- python310Packages.qcodes-contrib-drivers
- python310Packages.qcodes-contrib-drivers.dist
- python310Packages.qcodes.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
- python310Packages.shapely
- python310Packages.shapely.dist
- python310Packages.shapely18
- python310Packages.shapely18.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python310Packages.uranium
- python310Packages.wktutils
- python310Packages.wktutils.dist
- python310Packages.wrf-python
- python310Packages.wrf-python.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.asf-search
- python311Packages.asf-search.dist
- python311Packages.basemap
- python311Packages.basemap.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.cf-xarray
- python311Packages.cf-xarray.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.flask-admin
- python311Packages.flask-admin.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geoalchemy2
- python311Packages.geoalchemy2.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python311Packages.labelbox
- python311Packages.labelbox.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.owslib
- python311Packages.owslib.dist
- python311Packages.pgspecial
- python311Packages.pgspecial.dist
- python311Packages.pgvector
- python311Packages.pgvector.dist
- python311Packages.preprocess-cancellation
- python311Packages.preprocess-cancellation.dist
- python311Packages.psycopg
- python311Packages.psycopg.dist
- python311Packages.psycopg.doc
- python311Packages.pvextractor
- python311Packages.pvextractor.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pyosmium
- python311Packages.pyosmium.dist
- python311Packages.pyproj
- python311Packages.pyproj.dist
- python311Packages.pytest-postgresql
- python311Packages.pytest-postgresql.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.shapely
- python311Packages.shapely.dist
- python311Packages.shapely18
- python311Packages.shapely18.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist
- python311Packages.uranium
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python311Packages.wrf-python
- python311Packages.wrf-python.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- spatialite_gui
- spatialite_tools
- sumo
- udig
- valhalla
- vpv
