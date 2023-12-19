From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 12.6.6 -> 12.6.7
Date: Tue, 19 Dec 2023 17:46:07 +0000
Message-ID: <275334.c1863224305@nixpkgs.nixlore.dev>
In-Reply-To: <275334@nixpkgs.nixlore.dev>
References: <275334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275334#issuecomment-1863224305
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no new failures with this bump.

Result of `nixpkgs-review pr 275334` at 8c8b517d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.worldengine
- python311Packages.worldengine
- t-rex
- worldengine-cli

  6 packages failed to build:

- python310Packages.bsuite
- python310Packages.plotnine <https://gist.github.com/natsukium/dcfe7e65d69da9abd5fcebfa5fcd73ea>
- python310Packages.rlax
- python311Packages.bsuite
- python311Packages.plotnine <https://gist.github.com/natsukium/1e7416aceb9fa91dbd2a1bbedee02ba5>
- python311Packages.rlax

  76 packages built successfully:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- armadillo
- cloudcompare
- entwine
- gdal (python311Packages.gdal)
- gmt
- gnss-sdr
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- in-formant
- mapcache
- mapnik
- mapproxy
- mapserver
- merkaartor
- mysql-workbench
- octavePackages.mapping
- openmolcas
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
- python310Packages.django-bootstrap4
- python310Packages.fiona
- python310Packages.folium
- python310Packages.gdal
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.pygmt
- python310Packages.python-mapnik
- python310Packages.rasterio
- python310Packages.wktutils
- python311Packages.cartopy
- python311Packages.django-bootstrap4
- python311Packages.fiona
- python311Packages.folium
- python311Packages.geopandas
- python311Packages.osmnx
- python311Packages.pygmt
- python311Packages.python-mapnik
- python311Packages.rasterio
- python311Packages.wktutils
- pytrainer
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- udig
- vpv
