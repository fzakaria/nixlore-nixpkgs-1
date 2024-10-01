From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proj: 9.4.1 -> 9.5.0
Date: Tue, 01 Oct 2024 08:08:14 +0000
Message-ID: <342101.c2385077342@nixpkgs.nixlore.dev>
In-Reply-To: <342101@nixpkgs.nixlore.dev>
References: <342101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342101#issuecomment-2385077342
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342101` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python311Packages.worldengine
- python311Packages.worldengine.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.worldengine
- python312Packages.worldengine.dist

  154 packages failed to build:

- apacheHttpdPackages.mod_tile
- cloudcompare
- entwine
- gdal (python312Packages.gdal)
- gdalMinimal
- gmt
- gplates
- grass
- librasterlite2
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
- postgresql15JitPackages.postgis
- postgresql15JitPackages.postgis.doc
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
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist
- python311Packages.pygmt
- python311Packages.pygmt.dist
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
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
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
- python312Packages.rio-tiler
- python312Packages.rio-tiler.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python312Packages.wrf-python
- python312Packages.wrf-python.dist
- pytrainer
- pytrainer.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- spatialite_gui
- sumo
- t-rex
- udig
- vpv

  37 packages built:

- gnudatalanguage
- libLAS
- libgeotiff
- libgeotiff.dev
- libspatialite
- libspatialite.dev
- octavePackages.octproj
- osm2pgsql
- osmscout-server
- proj
- proj.dev
- python311Packages.basemap
- python311Packages.basemap.dist
- python311Packages.labelbox
- python311Packages.labelbox.dist
- python311Packages.opensfm
- python311Packages.opensfm.dist
- python311Packages.owslib
- python311Packages.owslib.dist
- python311Packages.pyproj
- python311Packages.pyproj.dist
- python311Packages.wrf-python
- python311Packages.wrf-python.dist
- python312Packages.basemap
- python312Packages.basemap.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.owslib
- python312Packages.owslib.dist
- python312Packages.pyproj
- python312Packages.pyproj.dist
- spatialite_tools
- survex
- therion
- tunnelx
- valhalla
- xastir

gdal tests are failing
```
____________ test_gdalwarp_lib_to_projection_without_inverse_method ____________

    @pytest.mark.require_proj(8, 0, 0)
    @gdaltest.enable_exceptions()
    def test_gdalwarp_lib_to_projection_without_inverse_method():

        with pytest.raises(Exception, match="No inverse operation"):
>           gdal.Warp(
                "",
                "../gdrivers/data/byte.tif",
                format="MEM",
                dstSRS="+proj=isea +datum=WGS84 +no_defs",
            )

/build/source/build/autotest/utilities/test_gdalwarp_lib.py:4077:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/kfsm0wlab1g3j1alliy9n3vdjik8lrk1-gdal-3.9.2/lib/python3.12/site-packages/osgeo/gdal.py:1154: in Warp
    return wrapper_GDALWarpDestName(destNameOrDestDS, srcDSTab, opts, callback, callback_data)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = ('', [<osgeo.gdal.Dataset; proxy of <Swig Object of type 'GDALDatasetShadow *' at 0x7ffdace2d4a0> >], <osgeo.gdal.GDALWarpAppOptions; proxy of <Swig Object of type 'GDALWarpAppOptions *' at 0x7ffdace2cea0> >, None, None)

    def wrapper_GDALWarpDestName(*args):
        r"""wrapper_GDALWarpDestName(char const * dest, int object_list_count, GDALWarpAppOptions warpAppOptions, GDALProgressFunc callback=0, void * callback_data=None) -> Dataset"""
>       return _gdal.wrapper_GDALWarpDestName(*args)
E       RuntimeError: Too many points (441 out of 441) failed to transform, unable to compute output bounds.

/nix/store/kfsm0wlab1g3j1alliy9n3vdjik8lrk1-gdal-3.9.2/lib/python3.12/site-packages/osgeo/gdal.py:8999: RuntimeError

During handling of the above exception, another exception occurred:

    @pytest.mark.require_proj(8, 0, 0)
    @gdaltest.enable_exceptions()
    def test_gdalwarp_lib_to_projection_without_inverse_method():

>       with pytest.raises(Exception, match="No inverse operation"):
E       AssertionError: Regex pattern did not match.
E        Regex: 'No inverse operation'
E        Input: 'Too many points (441 out of 441) failed to transform, unable to compute output bounds.'

/build/source/build/autotest/utilities/test_gdalwarp_lib.py:4076: AssertionError
=========================== short test summary info ============================
FAILED gcore/vsiaz.py::test_vsiaz_fake_write - TypeError: Failed expected string as 'msg' parameter, got 'int' instead.
Perhaps you meant to use a mark?
FAILED utilities/test_gdalwarp_lib.py::test_gdalwarp_lib_to_projection_without_inverse_method - AssertionError: Regex pattern did not match.
 Regex: 'No inverse operation'
 Input: 'Too many points (441 out of 441) failed to transform, unable to compute output bounds.'
= 2 failed, 12789 passed, 1418 skipped, 6 deselected, 6 xfailed in 270.75s (0:04:30) =
```
