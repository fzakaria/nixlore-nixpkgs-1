From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: 14.0.6 -> 16.0.6
Date: Mon, 18 Dec 2023 10:37:55 +0000
Message-ID: <275015.c1860072674@nixpkgs.nixlore.dev>
In-Reply-To: <275015@nixpkgs.nixlore.dev>
References: <275015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275015#issuecomment-1860072674
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275015` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- python310Packages.tiledb
- python310Packages.tiledb.dist
- python310Packages.worldengine
- python310Packages.worldengine.dist
- python311Packages.tiledb
- python311Packages.tiledb.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- t-rex
- worldengine-cli
- worldengine-cli.dist

  17 packages failed to build:

- linuxPackages_testing_bcachefs.opensnitch-ebpf (linuxKernel.packages.linux_testing_bcachefs.opensnitch-ebpf)
- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.django-bootstrap4
- python310Packages.django-bootstrap4.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.rlax
- python311Packages.rlax.dist

  111 packages built:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- bat-extras.prettybat
- clang-tools
- cloudcompare
- entwine
- gdal (python311Packages.gdal)
- gmt
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- linuxKernel.packages.linux_5_10.opensnitch-ebpf
- linuxPackages_5_10_hardened.opensnitch-ebpf (linuxKernel.packages.linux_5_10_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_5_15.opensnitch-ebpf
- linuxPackages_5_15_hardened.opensnitch-ebpf (linuxKernel.packages.linux_5_15_hardened.opensnitch-ebpf)
- linuxPackages.opensnitch-ebpf (linuxKernel.packages.linux_6_1.opensnitch-ebpf)
- linuxPackages_hardened.opensnitch-ebpf (linuxPackages_6_1_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_6_5.opensnitch-ebpf
- linuxPackages_6_5_hardened.opensnitch-ebpf (linuxKernel.packages.linux_6_5_hardened.opensnitch-ebpf)
- linuxPackages_latest.opensnitch-ebpf (linuxKernel.packages.linux_6_6.opensnitch-ebpf)
- linuxPackages_6_6_hardened.opensnitch-ebpf (linuxKernel.packages.linux_6_6_hardened.opensnitch-ebpf)
- linuxPackages_latest-libre.opensnitch-ebpf (linuxKernel.packages.linux_latest_libre.opensnitch-ebpf)
- linuxPackages-libre.opensnitch-ebpf (linuxKernel.packages.linux_libre.opensnitch-ebpf)
- linuxPackages_lqx.opensnitch-ebpf (linuxKernel.packages.linux_lqx.opensnitch-ebpf)
- linuxPackages_xanmod.opensnitch-ebpf (linuxKernel.packages.linux_xanmod.opensnitch-ebpf)
- linuxPackages_xanmod_latest.opensnitch-ebpf (linuxKernel.packages.linux_xanmod_latest.opensnitch-ebpf ,linuxPackages_xanmod_stable.opensnitch-ebpf)
- linuxPackages_zen.opensnitch-ebpf (linuxKernel.packages.linux_zen.opensnitch-ebpf)
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- nominatim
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
- postgresqlPackages.postgis (postgresql15Packages.postgis)
- postgresqlPackages.postgis.doc (postgresql15Packages.postgis.doc)
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- python310Packages.cartopy
- python310Packages.cartopy.dist
- python310Packages.fiona
- python310Packages.fiona.dist
- python310Packages.folium
- python310Packages.folium.dist
- python310Packages.gdal
- python310Packages.geopandas
- python310Packages.geopandas.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.pygmt
- python310Packages.pygmt.dist
- python310Packages.python-mapnik
- python310Packages.python-mapnik.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
- python310Packages.wktutils
- python310Packages.wktutils.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- tiledb
- udig
- vpv
- vscode-extensions.ms-vscode.cpptools
