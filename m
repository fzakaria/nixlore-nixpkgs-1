From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialindex: 1.9.3 -> 2.0.0
Date: Sat, 08 Jun 2024 20:06:52 +0000
Message-ID: <318245.c2156166653@nixpkgs.nixlore.dev>
In-Reply-To: <318245@nixpkgs.nixlore.dev>
References: <318245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318245#issuecomment-2156166653
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 318245` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages failed to build:

- gerbolyze
- gerbolyze.dist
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
- python311Packages.libpysal
- python311Packages.libpysal.dist
- python311Packages.mapclassify
- python311Packages.mapclassify.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.rtree
- python311Packages.rtree.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- spyder (python311Packages.spyder)
- spyder.dist (python311Packages.spyder.dist)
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
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.rtree
- python312Packages.rtree.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist

  7 packages built:

- libspatialindex
- minetest
- minetest-touch
- minetestclient
- minetestserver
- qgis
- qgis-ltr

* python311Packages.rtree.log
```
============================= test session starts ==============================                                                                                                                                                              │
│platform linux -- Python 3.11.9, pytest-8.1.1, pluggy-1.4.0                                                                                                                                                                                   │
│rootdir: /build/source                                                                                                                                                                                                                        │
│configfile: pyproject.toml                                                                                                                                                                                                                    │
│collecting ... ^Mcollected 40 items                                                                                                                                                                                                           │
│                                                                                                                                                                                                                                              │
│tests/test_finder.py ..                                                  [  5%]                                                                                                                                                               │
│tests/test_index.py F.......x............................                [ 97%]                                                                                                                                                               │
│tests/test_tpr.py .                                                      [100%]                                                                                                                                                               │
│                                                                                                                                                                                                                                              │
│=================================== FAILURES ===================================                                                                                                                                                              │
│______________________ IndexVersion.test_libsidx_version _______________________                                                                                                                                                              │
│                                                                                                                                                                                                                                              │
│self = <tests.test_index.IndexVersion testMethod=test_libsidx_version>                                                                                                                                                                        │
│                                                                                                                                                                                                                                              │
│    def test_libsidx_version(self) -> None:                                                                                                                                                                                                   │
│>       self.assertTrue(index.major_version == 1)                                                                                                                                                                                             │
│E       AssertionError: False is not true                                                                                                                                                                                                     │
│                                                                                                                                                                                                                                              │
│/build/source/tests/test_index.py:47: AssertionError                                                                                                       
```
