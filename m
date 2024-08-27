From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] miscellaneous swig3 -> swig4 updates
Date: Tue, 27 Aug 2024 03:50:34 +0000
Message-ID: <337609.c2311515520@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609#issuecomment-2311515520
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(These results are from before the latest batch of commits.)

Result of `nixpkgs-review pr 337609` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- python311Packages.n3fit
- python311Packages.n3fit.dist
- python311Packages.validphys2
- python311Packages.validphys2.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.validphys2
- python312Packages.validphys2.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- validphys2
- validphys2.dist

  11 packages failed to build:

- apacheHttpdPackages.mod_tile
- global-platform-pro
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python312Packages.pivy
- python312Packages.pivy.dist
- pytrainer
- pytrainer.dist
- t-rex

  151 packages built:

- cloudcompare
- cvc4
- entwine
- fityk
- freecad
- freecad-wayland
- gdal (python312Packages.gdal)
- gdalMinimal
- gplates
- grass
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- nnpdf (python312Packages.nnpdf)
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
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- proot
- python311Packages.babeltrace2
- python311Packages.babeltrace2.dev
- python311Packages.babeltrace2.man
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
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
- python311Packages.nnpdf
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.pivy
- python311Packages.pivy.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pyogrio
- python311Packages.pyogrio.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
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
- python312Packages.babeltrace2
- python312Packages.babeltrace2.dev
- python312Packages.babeltrace2.man
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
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
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- solc
- sumo
- vpv
- zeek

Result of `nixpkgs-review pr 337609` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- gplates
- python311Packages.n3fit
- python311Packages.n3fit.dist
- python311Packages.shimmy
- python311Packages.shimmy.dist
- python311Packages.validphys2
- python311Packages.validphys2.dist
- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.validphys2
- python312Packages.validphys2.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist
- sumo
- validphys2
- validphys2.dist
- vpv

  86 packages failed to build:

- gdal (python312Packages.gdal)
- gdalMinimal
- grass
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- octavePackages.mapping
- openorienteering-mapper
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
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
- postgresql15Packages.postgis
- postgresql15Packages.postgis.doc
- postgresql16JitPackages.postgis
- postgresql16JitPackages.postgis.doc
- postgresql16Packages.postgis
- postgresql16Packages.postgis.doc
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.python-mapnik
- python311Packages.python-mapnik.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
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
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- saga
- t-rex

  45 packages built:

- cvc4
- nnpdf (python312Packages.nnpdf)
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.django-bootstrap4
- python311Packages.django-bootstrap4.dist
- python311Packages.django-bootstrap5
- python311Packages.django-bootstrap5.dist
- python311Packages.fiona
- python311Packages.fiona.dist
- python311Packages.folium
- python311Packages.folium.dist
- python311Packages.gdal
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
- python311Packages.nnpdf
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pyogrio
- python311Packages.pyogrio.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.rio-tiler
- python311Packages.rio-tiler.dist
- python311Packages.rioxarray
- python311Packages.rioxarray.dist
- python311Packages.wktutils
- python311Packages.wktutils.dist
- zeek

Linux looks to be in a good state. Darwin is doing badly, but my (naive) regression script points to `gdal` as the only new failure driving a cascade of other ones, but the failure doesn’t look like something obviously SWIG‐related. I’ll run the build again and see if it’s just flaky.

Can I ask your intentions for this PR – are you going to try and get everything not on `swig4` onto it one by one, or just handling some simple cases for now? I’m definitely in favour of switching the default, and I’d prefer the things pinned to `swig4` here lose their version pin once that happens, to reduce the likelihood of future spurious pins. I think it would be okay to just switch `swig` to `swig4` (presumably in the next staging cycle), pin what fails back to `swig3`, and then tackle that long tail, which might be easier than hunting down unnecessary pins one‐by‐one like this. But you’re the one doing the work here, so I’ll follow your lead; just let me know what your plans are :)
