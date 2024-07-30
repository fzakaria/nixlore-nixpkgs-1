From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialindex: 1.9.3 -> 2.0.0
Date: Tue, 30 Jul 2024 10:53:33 +0000
Message-ID: <318245.c2258063164@nixpkgs.nixlore.dev>
In-Reply-To: <318245@nixpkgs.nixlore.dev>
References: <318245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318245#issuecomment-2258063164
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318245` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.shimmy
- python312Packages.shimmy.dist

  4 packages failed to build:

- spyder (python312Packages.spyder)
- spyder.dist (python312Packages.spyder.dist)
- qgis
- qgis-ltr

  63 packages built:

- gerbolyze
- gerbolyze.dist
- libspatialindex
- minetest
- minetest-touch
- minetestclient
- minetestserver
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.geodatasets
- python311Packages.geodatasets.dist
- python311Packages.geopandas
- python311Packages.geopandas.dist
- python311Packages.gerbonara
- python311Packages.gerbonara.dist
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
- python311Packages.rtree
- python311Packages.rtree.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.spyder
- python311Packages.spyder.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.gerbonara
- python312Packages.gerbonara.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.rtree
- python312Packages.rtree.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist

# Logs
qgis (not caused by this PR, fails in master as well):
```
  > configure: error: *** Unable to locate suitable (>=1.7.1) PDAL library.            
```
