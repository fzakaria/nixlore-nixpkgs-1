From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] superlu, apbs, hdf4: fix build with clang 16
Date: Wed, 01 Nov 2023 08:45:15 +0000
Message-ID: <264692.c1788608003@nixpkgs.nixlore.dev>
In-Reply-To: <264692@nixpkgs.nixlore.dev>
References: <264692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264692#issuecomment-1788608003
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 264692` at d5f9e4c7 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- gplates
- openorienteering-mapper
- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.pygmt
- python310Packages.pygmt.dist
- python310Packages.worldengine
- python310Packages.worldengine.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- t-rex
- worldengine-cli
- worldengine-cli.dist

  78 packages failed to build:

- gdal (python311Packages.gdal)
- gnudatalanguage
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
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
- postgresqlPackages.postgis (postgresql15Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql15Packages.postgis.doc)
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- python310Packages.cartopy
- python310Packages.cartopy.dist
- python310Packages.django-bootstrap4
- python310Packages.django-bootstrap4.dist
- python310Packages.fiona
- python310Packages.fiona.dist
- python310Packages.folium
- python310Packages.folium.dist
- python310Packages.gdal
- python310Packages.geopandas
- python310Packages.geopandas.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
- python310Packages.wktutils
- python310Packages.wktutils.dist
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
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- saga

  7 packages built successfully:

- apbs
- armadillo
- hdf4
- hdf4.bin
- hdf4.dev
- hdfview
- superlu
