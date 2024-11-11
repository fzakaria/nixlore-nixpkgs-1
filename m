From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: 3.2.5 -> 3.3.0
Date: Mon, 11 Nov 2024 12:36:00 +0000
Message-ID: <348674.c2468077766@nixpkgs.nixlore.dev>
In-Reply-To: <348674@nixpkgs.nixlore.dev>
References: <348674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348674#issuecomment-2468077766
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348674`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- ovftool
- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- worldengine-cli
- worldengine-cli.dist

  :x: 6 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- t-rex

  :white_check_mark: 202 packages built:

- blahtexml
- blahtexml.doc
- brewtarget
- cloudcompare
- dbxml
- dbxml.bin
- dbxml.dev
- enigma
- entwine
- far2l
- freecad
- freecad-wayland
- gdal (python312Packages.gdal)
- gdalMinimal
- geant4
- gmt
- gplates
- gr-framework
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- libcutl
- libdigidocpp
- libdigidocpp.bin
- libdigidocpp.dev
- libdigidocpp.lib
- libe57format
- liblinphone
- linphone
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- megaglest
- merkaartor
- meshlab
- mysql-workbench
- octavePackages.mapping
- open-vm-tools
- open-vm-tools-headless
- open-vm-tools-headless.dev
- open-vm-tools.dev
- openorienteering-mapper
- opensaml-cpp
- paraview
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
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
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresqlJitPackages.postgis (postgresql16JitPackages.postgis)
- postgresqlJitPackages.postgis.doc (postgresql16JitPackages.postgis.doc)
- postgresqlPackages.postgis (postgresql16Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql16Packages.postgis.doc)
- postgresql17JitPackages.postgis
- postgresql17JitPackages.postgis.doc
- postgresql17Packages.postgis
- postgresql17Packages.postgis.doc
- pwsafe
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python311Packages.drf-extra-fields
- python311Packages.drf-extra-fields.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
- python311Packages.geant4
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
- python311Packages.morecantile
- python311Packages.morecantile.dist
- python311Packages.netbox-documents
- python311Packages.netbox-documents.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.pymeshlab (python312Packages.pymeshlab)
- python311Packages.pyogrio
- python311Packages.pyogrio.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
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
- python312Packages.geant4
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
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qdigidoc
- qgis
- qgis-ltr
- qmapshack
- ringing-lib
- saga
- shibboleth-sp
- sigil
- sumo
- survex
- tests.pkg-config.defaultPkgConfigPackages.xerces-c
- therion
- tunnelx
- udig
- vpv
- xalanc
- xercesc
- xml-security-c
- xml-tooling-c
- xmlcopyeditor
- xqilla
- xsd
