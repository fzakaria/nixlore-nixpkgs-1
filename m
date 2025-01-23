From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valhalla: 3.4.0 -> 3.5.1
Date: Thu, 23 Jan 2025 18:16:38 +0000
Message-ID: <375449.c2610625692@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449#issuecomment-2610625692
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375449`

---
### `x86_64-linux`

  :fast_forward: 19 packages marked as broken and skipped:

- froide
- froide.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.worldengine
- python313Packages.worldengine.dist
- t-rex
- worldengine-cli
- worldengine-cli.dist

  :x: 37 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- cloudcompare
- osmscout-server
- otb
- python312Packages.bsuite
- python312Packages.bsuite.dist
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
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- spatialite_tools

  :white_check_mark: 95 packages built:

- entwine
- gdal (python312Packages.gdal)
- gdalMinimal
- gmt
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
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
- openorienteering-mapper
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
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.gdal
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- spatialite-gui
- sumo
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv
