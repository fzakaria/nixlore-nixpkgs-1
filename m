From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proj: 9.5.1 -> 9.6.0
Date: Sun, 16 Mar 2025 12:42:46 +0000
Message-ID: <390134.c2727375499@nixpkgs.nixlore.dev>
In-Reply-To: <390134@nixpkgs.nixlore.dev>
References: <390134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390134#issuecomment-2727375499
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 390134`

---
### `x86_64-linux`

  :fast_forward: 19 packages marked as broken and skipped:

- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- python312Packages.wrf-python
- python312Packages.wrf-python.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python313Packages.worldengine
- python313Packages.worldengine.dist
- python313Packages.wrf-python
- python313Packages.wrf-python.dist
- t-rex
- worldengine-cli
- worldengine-cli.dist

  :x: 195 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- entwine
- gdal (python312Packages.gdal)
- gdalMinimal
- gmt
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- octavePackages.mapping
- openorienteering-mapper
- osmscout-server
- otb
- paraview
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
- postgresql13JitPackages.postgis
- postgresql13JitPackages.postgis.doc
- postgresql13Packages.postgis
- postgresql13Packages.postgis.doc
- postgresql14JitPackages.postgis
- postgresql14JitPackages.postgis.doc
- postgresql14Packages.postgis
- postgresql14Packages.postgis.doc
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- postgresqlJitPackages.postgis (postgresql17JitPackages.postgis)
- postgresqlJitPackages.postgis.doc (postgresql17JitPackages.postgis.doc)
- postgresqlPackages.postgis (postgresql17Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql17Packages.postgis.doc)
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.gdal
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.opensfm
- python313Packages.opensfm.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv

  :white_check_mark: 23 packages built:

- gnudatalanguage
- libLAS
- libgeotiff
- libgeotiff.dev
- librasterlite2
- libspatialite
- libspatialite.dev
- octavePackages.octproj
- osm2pgsql
- proj
- proj.dev
- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- python313Packages.basemap
- python313Packages.basemap.dist
- python313Packages.pyproj
- python313Packages.pyproj.dist
- spatialite-gui
- spatialite-tools
- xastir
- xygrib
