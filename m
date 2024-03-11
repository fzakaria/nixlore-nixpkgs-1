From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: bump java source option
Date: Mon, 11 Mar 2024 18:44:16 +0000
Message-ID: <295070.c1989192028@nixpkgs.nixlore.dev>
In-Reply-To: <295070@nixpkgs.nixlore.dev>
References: <295070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295070#issuecomment-1989192028
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 295070` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- t-rex

  13 packages failed to build:

- apacheHttpdPackages.mod_tile
- cloudcompare
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.gdal
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist

  76 packages built:

- entwine
- gdal (python311Packages.gdal)
- gdalMinimal
- gmt
- gplates
- grass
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
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- udig
- vpv
