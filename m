From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Wed, 17 Sep 2025 00:49:12 +0000
Message-ID: <364094.c3300806387@nixpkgs.nixlore.dev>
In-Reply-To: <364094@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#issuecomment-3300806387
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 364094`
Commit: `2011dea6cb8aa487108b00d07e4a7abfeb636f2a`

---
### `aarch64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- gpsbabel-gui
- gpsbabel-gui.doc
- merkaartor
- pytrainer
- pytrainer.dist
- skytemple
- skytemple.dist

  :x: 503 packages failed to build:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- brmodelo
- buck
- charmcraft
- charmcraft.dist
- checkov
- checkov.dist
- cloudcompare
- collabora-online
- csxcad
- domination
- eddy
- eddy.dist
- elmerfem
- entwine
- exhibit
- expliot
- expliot.dist
- ezminc
- f3d
- f3d.man
- flattenReferencesGraph
- flattenReferencesGraph.dist
- freecad
- freemind
- freetts
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- gdcm
- ghidra-extensions.ghidraninja-ghidra-scripts
- gotenberg
- gotenberg.hyphen
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- ili2c
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- jasmin
- javacc
- jetbrains.aqua
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea-community (jetbrains.idea-community-bin)
- jetbrains.idea-community-src
- jetbrains.idea-ultimate
- jetbrains.jdk
- jetbrains.jdk.debug
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community (jetbrains.pycharm-community-src)
- jetbrains.pycharm-community-bin
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jetbrains.writerside
- jing (jing-trang)
- jitsi
- jpsxdec
- rep (kakounePlugins.rep)
- kawa
- libreoffice (libreoffice-still)
- libreoffice-collabora
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt (libreoffice-qt-still)
- libreoffice-qt-fresh
- libreoffice-qt-fresh-unwrapped
- libreoffice-qt-unwrapped (libreoffice-qt-still-unwrapped)
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- lomiri.lomiri-docviewer-app
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- miktex
- mirtk
- mkgmap-splitter
- mysql-workbench
- nbutools
- nbutools.dist
- octavePackages.arduino
- octavePackages.dicom
- octavePackages.mapping
- openems
- osmscout-server
- otb
- paperwork
- paperwork.dist
- paraview
- pattypan
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- polymake
- processing
- python312Packages.binsync
- python312Packages.binsync.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.craft-application
- python312Packages.craft-application.dist
- python312Packages.craft-parts
- python312Packages.craft-parts.dist
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
- python312Packages.gdcm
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
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.jaydebeapi
- python312Packages.jaydebeapi.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.libbs
- python312Packages.libbs.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.paperwork-backend
- python312Packages.paperwork-backend.dist
- python312Packages.paperwork-shell
- python312Packages.paperwork-shell.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyhidra
- python312Packages.pyhidra.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-stac
- python312Packages.rio-stac.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tabula-py
- python312Packages.tabula-py.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.binsync
- python313Packages.binsync.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.craft-application
- python313Packages.craft-application.dist
- python313Packages.craft-parts
- python313Packages.craft-parts.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdcm
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.jaydebeapi
- python313Packages.jaydebeapi.dist
- python313Packages.jpype1
- python313Packages.jpype1.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.libbs
- python313Packages.libbs.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.paperwork-backend
- python313Packages.paperwork-backend.dist
- python313Packages.paperwork-shell
- python313Packages.paperwork-shell.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyhidra
- python313Packages.pyhidra.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.tabula-py
- python313Packages.tabula-py.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
- qmapshack
- rockcraft
- rockcraft.dist
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rtabmap
- saga
- snapcraft
- snapcraft.dist
- sumo
- survex
- tang
- tang.man
- teensyduino
- textidote
- therion
- tunnelx
- unoconv
- valhalla
- vpv
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt5
- vtkWithQt6
- xmloscopy
- xtreemfs

  :white_check_mark: 59 packages built:

- DisnixWebService
- abcl
- ant
- arduino
- arduino-core
- arduino-core-unwrapped
- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- axis2
- binwalk
- calcoo
- clevis
- clevis.man
- dayon
- disorderfs
- druid
- fop
- gdal (python313Packages.gdal)
- gephi
- ghidra-extensions.wasm
- gmt
- gogui
- hal-hardware-analyzer
- hexgui
- hydraAntLogger
- i2p
- igraph
- igraph.dev
- igraph.doc
- jailer
- jameica
- java-service-wrapper
- javaCup
- jdepend
- jedit
- jetbrains.jcef
- jetbrains.jcef.unpacked
- jffi
- jna
- jogl
- libleidenalg
- liquibase
- luksmeta
- mkgmap
- mysql_jdbc
- openorienteering-mapper
- openrocket
- peergos
- projectlibre
- python312Packages.gdal
- python312Packages.jpype1
- python312Packages.jpype1.dist
- sleuthkit
- squirrel-sql
- trimmomatic
- tvbrowser
- wpcleaner

---

Error logs: `aarch64-linux`

brmodelo
<pre>    [javac] /build/source/src/controlador/editores/JListItemParaItemLegenda.java:7: error: package com.sun.java.swing.plaf.windows.WindowsBorders does not exist
    [javac] import com.sun.java.swing.plaf.windows.WindowsBorders.DashedBorder;
    [javac]                                                      ^
    [javac] /build/source/src/controlador/editores/JListItemParaItemLegenda.java:32: error: cannot find symbol
    [javac]         setBorder(new DashedBorder(Color.gray));
    [javac]                       ^
    [javac]   symbol:   class DashedBorder
    [javac]   location: class JListItemParaItemLegenda
    [javac] Note: Some input files use or override a deprecated API.
    [javac] Note: Recompile with -Xlint:deprecation for details.
    [javac] Note: Some input files use unchecked or unsafe operations.
    [javac] Note: Recompile with -Xlint:unchecked for details.
    [javac] 2 errors
    [javac] 4 warnings

BUILD FAILED
/build/source/nbproject/build-impl.xml:1096: The following error occurred while executing this line:
/build/source/nbproject/build-impl.xml:397: Compile failed; see the compiler error output for details.

Total time: 11 seconds</pre>

buck
<pre>    [javac] [compiled 538 lines in 945 ms: 569.3 lines/s]
    [javac] [6 .class files generated]
      [jar] Building jar: /build/source/ant-out/buck-modules-ap.jar

checkversion:

compile-testrunner:
    [mkdir] Created dir: /build/source/ant-out/testrunner/classes
    [javac] Compiling 18 source files to /build/source/ant-out/testrunner/classes
    [javac] warning: [options] source value 8 is obsolete and will be removed in a future release
    [javac] warning: [options] target value 8 is obsolete and will be removed in a future release
    [javac] warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
    [javac] error: warnings found and -Werror specified
    [javac] 1 error
    [javac] 3 warnings

BUILD FAILED
/build/source/build.xml:385: Compile failed; see the compiler error output for details.

Total time: 2 seconds</pre>

domination
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Buildfile: /build/Domination-r2664/swingUI/build.xml

classes:
     [echo] Java/JVM version: 21
     [echo] Java/JVM detail version: 21.0.8
    [mkdir] Created dir: /build/Domination-r2664/swingUI/build/classes
    [mkdir] Created dir: /build/Domination-r2664/swingUI/dist
    [javac] /build/Domination-r2664/swingUI/build.xml:116: warning: 'includeantruntime' was not set, defaulting to build.sysclasspath=last; set to false for repeatable builds
    [javac] Compiling 131 source files to /build/Domination-r2664/swingUI/build/classes
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 5
    [javac] error: Source option 5 is no longer supported. Use 8 or later.
    [javac] error: Target option 5 is no longer supported. Use 8 or later.

BUILD FAILED
/build/Domination-r2664/swingUI/build.xml:116: Compile failed; see the compiler error output for details.

Total time: 2 seconds</pre>

freemind
<pre>
init:
     [echo] FreeMind Version = 1.0.1, build 6.
     [echo] Checking for duplicate Resource strings

xmlbind.checkStatusOfGeneration:

gen:

build:
    [mkdir] Created dir: /build/bin/classes
    [javac] Compiling 372 source files to /build/bin/classes
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 6
    [javac] error: Source option 6 is no longer supported. Use 8 or later.
    [javac] error: Target option 6 is no longer supported. Use 8 or later.

BUILD FAILED
/build/freemind/build.xml:157: Compile failed; see the compiler error output for details.

Total time: 2 seconds</pre>

freetts
<pre>/build/source/freetts-1.2.2
Buildfile: /build/source/freetts-1.2.2/build.xml

check_jsapi_jar.isPresent:

issue_jsapi_warning:

set_patternset_to_compile:

compile_src:
    [mkdir] Created dir: /build/source/freetts-1.2.2/bld/classes
    [javac] /build/source/freetts-1.2.2/build.xml:131: warning: 'includeantruntime' was not set, defaulting to build.sysclasspath=last; set to false for repeatable builds
    [javac] Compiling 131 source files to /build/source/freetts-1.2.2/bld/classes
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 1.4
    [javac] error: Source option 1.4 is no longer supported. Use 8 or later.

BUILD FAILED
/build/source/freetts-1.2.2/build.xml:131: Compile failed; see the compiler error output for details.

Total time: 1 second</pre>

gplates
<pre>      |                                                                     ^
/nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/int.h: In member function 'CGAL::Modular_traits<long int>::Residue_type CGAL::Modular_traits<long int>::Modular_image::operator()(long int)':
/nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/int.h:138:40: note: parameter passing for argument of type 'CGAL::Residue' when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
  138 |         Residue_type operator()(long i){
      |                                        ^
/nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/int.h: In member function 'std::pair<double, double> CGAL::Real_embeddable_traits<long unsigned int>::To_interval::operator()(const CGAL::INTERN_RET::Real_embeddable_traits_base<long unsigned int, std::integral_constant<bool, true> >::Type&) const':
/nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/int.h:278:69: note: parameter passing for argument of type 'std::pair<double, double>' when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
  278 |         std::pair<double, double> operator()( const Type& x ) const {
      |                                                                     ^
In file included from /nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/Algebraic_structure_traits.h:22,
                 from /nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/number_utils.h:21,
                 from /nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/Hilbert_sort_middle_2.h:19,
                 from /nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/Hilbert_sort_2.h:17,
                 from /nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/hilbert_sort.h:19,
                 from /nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/spatial_sort.h:17,
                 from /nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/Triangulation_2.h:36:
/nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/Residue.h: In member function 'CGAL::Coercion_traits<short int, CGAL::Residue>::Type CGAL::Coercion_traits<short int, CGAL::Residue>::Cast::operator()(const CGAL::Residue&) const':
/nix/store/90zdahxdps06fy7z1367ccq99jkjr5dl-cgal-6.0.1/include/CGAL/Residue.h:41:1: note: parameter passing for argument of type 'CGAL::Residue' when C++17 is enabled changed to match C++14 8;;https://gcc.gnu.org/gcc-10/changes.html#empty_basein GCC 10.18;;
   41 | CGAL_DEFINE_COERCION_TRAITS_FROM_TO(short,CGAL::Residue)
      | ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~</pre>

ili2c
<pre>genmetavalue:
     [java] ANTLR Parser Generator   Version 2.7.6 (2005-12-22)   1989-2005

genmodelscan:
     [java] ANTLR Parser Generator   Version 2.7.6 (2005-12-22)   1989-2005

ili1undef:
     [java] ANTLR Parser Generator   Version 2.7.6 (2005-12-22)   1989-2005

compile-core:
    [mkdir] Created dir: /build/source/build/classes-core
    [javac] Compiling 202 source files to /build/source/build/classes-core
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 6
    [javac] error: Source option 6 is no longer supported. Use 8 or later.
    [javac] error: Target option 6 is no longer supported. Use 8 or later.

BUILD FAILED
/build/source/build.xml:154: Compile failed; see the compiler error output for details.

Total time: 11 seconds</pre>

jasmin
<pre>prepare:
    [mkdir] Created dir: /build/jasmin-2.4/build
    [mkdir] Created dir: /build/jasmin-2.4/build/lib
     [copy] Copying 29 files to /build/jasmin-2.4/build/lib

prepare-jasmin:
    [mkdir] Created dir: /build/jasmin-2.4/build/jasmin/src
    [mkdir] Created dir: /build/jasmin-2.4/build/jasmin/classes
     [copy] Copying 106 files to /build/jasmin-2.4/build/jasmin/src

compile-jasmin:
    [javac] /build/jasmin-2.4/build.xml:168: warning: 'includeantruntime' was not set, defaulting to build.sysclasspath=last; set to false for repeatable builds
    [javac] Compiling 102 source files to /build/jasmin-2.4/build/jasmin/classes
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 1.4
    [javac] error: Source option 1.4 is no longer supported. Use 8 or later.

BUILD FAILED
/build/jasmin-2.4/build.xml:168: Compile failed; see the compiler error output for details.

Total time: 1 second</pre>

javacc
<pre>test:
     [java] Java Compiler Compiler Version 7.0.13 (Parser Generator)
     [java] (type "javacc" with no arguments for help)
     [java] Reading from file javacode.jj . . .
     [java] Warning: Output directory "out-dir" does not exist. Creating the directory.
     [java] File "TokenMgrError.java" does not exist.  Will create one.
     [java] File "ParseException.java" does not exist.  Will create one.
     [java] File "Token.java" does not exist.  Will create one.
     [java] File "SimpleCharStream.java" does not exist.  Will create one.
     [java] Parser generated with 0 errors and 1 warnings.
    [javac] Compiling 7 source files to /build/source/test/javacodeLA/out-dir
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 7
    [javac] error: Source option 7 is no longer supported. Use 8 or later.

BUILD FAILED
/build/source/build.xml:372: The following error occurred while executing this line:
/build/source/test/build.xml:38: The following error occurred while executing this line:
/build/source/test/javacodeLA/build.xml:42: Compile failed; see the compiler error output for details.

Total time: 7 seconds</pre>

jing
<pre>
jar:

init:
    [mkdir] Created dir: /build/source/build
     [copy] Copying 29 files to /build/source/doc

mod.util.compile-main:
    [mkdir] Created dir: /build/source/build/mod/util/classes/main
    [javac] /build/source/modbuild.xml:1735: warning: 'includeantruntime' was not set, defaulting to build.sysclasspath=last; set to false for repeatable builds
    [javac] Compiling 34 source files to /build/source/build/mod/util/classes/main
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 7
    [javac] error: Source option 7 is no longer supported. Use 8 or later.
    [javac] error: Target option 7 is no longer supported. Use 8 or later.

BUILD FAILED
/build/source/build.xml:57: The following error occurred while executing this line:
/build/source/modbuild.xml:1735: Compile failed; see the compiler error output for details.

Total time: 1 second</pre>

jitsi
<pre>    [javac]         new Locale("gu"), // LC_GUJARATI  Gujarati
    [javac]         ^
    [javac] /build/source/test/net/java/sip/communicator/slick/protocol/icq/TestOperationSetServerStoredInfo.java:1013: warning: [deprecation] Locale(String) in Locale has been deprecated
    [javac]         new Locale("ta"), // LC_TAMIL Tamil
    [javac]         ^
    [javac] /build/source/test/net/java/sip/communicator/slick/protocol/icq/TestOperationSetServerStoredInfo.java:1014: warning: [deprecation] Locale(String) in Locale has been deprecated
    [javac]         new Locale("be"), // LC_BELORUSSIAN   Belorussian
    [javac]         ^
    [javac] /build/source/test/net/java/sip/communicator/slick/runner/XmlFormatter.java:176: warning: [removal] Long(long) in Long has been deprecated and marked for removal
    [javac]         testStarts.put(test, new Long(System.currentTimeMillis()));
    [javac]                              ^
    [javac] Note: Some input files use unchecked or unsafe operations.
    [javac] Note: Recompile with -Xlint:unchecked for details.
    [javac] 27 errors
    [javac] 724 warnings

BUILD FAILED
/build/source/build.xml:269: Compile failed; see the compiler error output for details.

Total time: 38 seconds</pre>

jpsxdec
<pre>     [copy] Copying /build/source/jpsxdec/src-lib/com/l2fprod/common/swing/plaf/DirectoryChooserUIRB_ja.properties to /build/source/jpsxdec/_ant/build/com/l2fprod/common/swing/plaf/DirectoryChooserUIRB_ja.properties
     [copy] Copying /build/source/jpsxdec/src-lib/com/l2fprod/common/util/AllRB.properties to /build/source/jpsxdec/_ant/build/com/l2fprod/common/util/AllRB.properties
     [copy] Copying /build/source/jpsxdec/src-lib/com/l2fprod/common/util/AllRB_de.properties to /build/source/jpsxdec/_ant/build/com/l2fprod/common/util/AllRB_de.properties
     [copy] Copying /build/source/jpsxdec/src-lib/org/openide/awt/resources/arrow.png to /build/source/jpsxdec/_ant/build/org/openide/awt/resources/arrow.png

compile:
     [echo] Be sure to set JAVA_HOME to JDK 8 directory before building.
    [javac] Compiling 410 source files to /build/source/jpsxdec/_ant/build
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 8
    [javac] warning: [options] source value 8 is obsolete and will be removed in a future release
    [javac] warning: [options] target value 8 is obsolete and will be removed in a future release
    [javac] warning: [options] To suppress warnings about obsolete options, use -Xlint:-options.
    [javac] error: warnings found and -Werror specified
    [javac] 1 error
    [javac] 4 warnings

BUILD FAILED
/build/source/jpsxdec/build.xml:127: Compile failed; see the compiler error output for details.

Total time: 16 seconds</pre>

kawa
<pre>    [javac] 	t.stop();
    [javac] 	 ^
    [javac] /build/kawa-3.1.1/kawa/standard/make.java:38: error: reference to Record is ambiguous
    [javac] 	Record.set1(arg, key.getName(), result);
    [javac] 	^
    [javac]   both class kawa.lang.Record in kawa.lang and class java.lang.Record in java.lang match
    [javac] /build/kawa-3.1.1/gnu/kawa/sax/ContentConsumer.java:317: warning: [removal] finalize() in Object has been deprecated and marked for removal
    [javac]   public void finalize()
    [javac]               ^
    [javac] Note: Some input files use or override a deprecated API.
    [javac] Note: Recompile with -Xlint:deprecation for details.
    [javac] Note: Some input files use unchecked or unsafe operations.
    [javac] Note: Recompile with -Xlint:unchecked for details.
    [javac] 2 errors
    [javac] 52 warnings

BUILD FAILED
/build/kawa-3.1.1/build.xml:607: Compile failed; see the compiler error output for details.

Total time: 7 seconds</pre>

libreoffice-fresh-unwrapped
<pre>[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_pathobject.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_pattern.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_shadingobject.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_shadingpattern.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_streamcontentparser.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_streamparser.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_textobject.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_textstate.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/page/cpdf_tilingpattern.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cfdf_document.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_array.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_boolean.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_crypto_handler.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_data_avail.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_dictionary.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_document.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_hint_tables.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_indirect_object_holder.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_linearized_header.cpp
[CXX] workdir/UnpackedTarball/pdfium/core/fpdfapi/parser/cpdf_name.cpp</pre>

libreoffice-qt-fresh-unwrapped
<pre>[CXX] workdir/UnpackedTarball/skia/src/core/SkCompressedDataUtils.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkContourMeasure.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkConvertPixels.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkCpu.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkCubicClipper.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkCubicMap.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkData.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDataTable.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDescriptor.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDevice.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDistanceFieldGen.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDocument.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDraw.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDrawBase.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDrawShadowInfo.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDraw_atlas.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDraw_text.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDraw_vertices.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkDrawable.cpp
[CXX] workdir/UnpackedTarball/skia/src/core/SkEdge.cpp</pre>

libreoffice-qt-unwrapped
<pre>[CXX] workdir/UnpackedTarball/skia/src/utils/SkCustomTypeface.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkJSON.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkJSONWriter.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkMatrix22.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkMultiPictureDocument.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkNullCanvas.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkNWayCanvas.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkOSPath.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkOrderedFontMgr.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkPaintFilterCanvas.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkParseColor.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkParse.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkParsePath.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkPatchUtils.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkPolyUtils.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkShaderUtils.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkShadowTessellator.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkShadowUtils.cpp
[CXX] workdir/UnpackedTarball/skia/src/utils/SkTextUtils.cpp
[CXX] workdir/UnpackedTarball/skia/src/xps/SkXPSDevice.cpp</pre>

miktex
<pre>      |                            ^~~~~~~~
/build/source/Libraries/MiKTeX/Core/Session/miktex.cpp: In function ‘MiKTeX::ABF3880A6239B84E87DC7E727A8BBFD4::RSA_ptr MiKTeX::ABF3880A6239B84E87DC7E727A8BBFD4::LoadPublicKey_OpenSSL(const MiKTeX::Util::PathName&)’:
/build/source/Libraries/MiKTeX/Core/Session/miktex.cpp:677:29: warning: ‘RSA* d2i_RSA_PUBKEY_bio(BIO*, RSA**)’ is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  677 |     rsa = d2i_RSA_PUBKEY_bio(mem.get(), nullptr);
      |           ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
/nix/store/hg5ryywl9xqg82kvzwvqkx4m2yckkdsg-openssl-3.5.1-dev/include/openssl/x509.h:638:28: note: declared here
  638 | OSSL_DEPRECATEDIN_3_0 RSA *d2i_RSA_PUBKEY_bio(BIO *bp, RSA **rsa);
      |                            ^~~~~~~~~~~~~~~~~~
/build/source/Libraries/MiKTeX/Core/Session/miktex.cpp:682:30: warning: ‘RSA* PEM_read_RSA_PUBKEY(FILE*, RSA**, int (*)(char*, int, int, void*), void*)’ is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  682 |     rsa = PEM_read_RSA_PUBKEY(stream.GetFile(), nullptr, nullptr, nullptr);
      |           ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/hg5ryywl9xqg82kvzwvqkx4m2yckkdsg-openssl-3.5.1-dev/include/openssl/pem.h:458:1: note: declared here
  458 | DECLARE_PEM_rw_attr(OSSL_DEPRECATEDIN_3_0, RSA_PUBKEY, RSA)
      | ^~~~~~~~~~~~~~~~~~~
/build/source/Libraries/MiKTeX/Core/Session/miktex.cpp:688:31: warning: ‘void RSA_free(RSA*)’ is deprecated: Since OpenSSL 3.0 [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  688 |   return RSA_ptr(rsa, RSA_free);
      |                               ^
/nix/store/hg5ryywl9xqg82kvzwvqkx4m2yckkdsg-openssl-3.5.1-dev/include/openssl/rsa.h:304:28: note: declared here
  304 | OSSL_DEPRECATEDIN_3_0 void RSA_free(RSA *r);
      |                            ^~~~~~~~</pre>

mysql-workbench
<pre>/build/mysql-workbench-community-8.0.43-src/library/grt/src/grt.h:1388:40: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
 1388 |     explicit ListRef<internal::Integer>(const ValueRef &lvalue) : BaseListRef(lvalue) {
      |                                        ^
/build/mysql-workbench-community-8.0.43-src/library/grt/src/grt.h:1388:40: note: remove the '< >'
/build/mysql-workbench-community-8.0.43-src/library/grt/src/grt.h:1816:37: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
 1816 |     explicit ListRef<internal::Dict>(const ValueRef &lvalue) : BaseListRef(lvalue) {
      |                                     ^
/build/mysql-workbench-community-8.0.43-src/library/grt/src/grt.h:1816:37: note: remove the '< >'
[394/788] Building CXX object backend/wbpublic/CMakeFiles/wbpublic.dir/grtdb/db_object_helpers.cpp.o
In file included from /build/mysql-workbench-community-8.0.43-src/backend/wbpublic/grtdb/db_object_helpers.h:27,
                 from /build/mysql-workbench-community-8.0.43-src/backend/wbpublic/grtdb/db_object_helpers.cpp:33:
/build/mysql-workbench-community-8.0.43-src/library/grt/src/grt.h:1388:40: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
 1388 |     explicit ListRef<internal::Integer>(const ValueRef &lvalue) : BaseListRef(lvalue) {
      |                                        ^
/build/mysql-workbench-community-8.0.43-src/library/grt/src/grt.h:1388:40: note: remove the '< >'
/build/mysql-workbench-community-8.0.43-src/library/grt/src/grt.h:1816:37: warning: template-id not allowed for constructor in C++20 [-Wtemplate-id-cdtor]
 1816 |     explicit ListRef<internal::Dict>(const ValueRef &lvalue) : BaseListRef(lvalue) {
      |                                     ^
/build/mysql-workbench-community-8.0.43-src/library/grt/src/grt.h:1816:37: note: remove the '< >'
[395/788] Linking CXX shared library library/parsers/libparsers.so.8.0.43</pre>

textidote
<pre>
check-rt:
     [echo] Local bootstrap JAR is not present

download-deps:
     [echo] Checking if Bullwinkle is installed
     [echo] Checking if Language Tool is installed
     [echo] Checking if json-lif is installed

compile:
    [mkdir] Created dir: /build/textidote-populated-src-0.8.3/Source/Core/bin
    [javac] Compiling 37 source files to /build/textidote-populated-src-0.8.3/Source/Core/bin
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 6
    [javac] error: Source option 6 is no longer supported. Use 8 or later.
    [javac] error: Target option 6 is no longer supported. Use 8 or later.

BUILD FAILED
/build/textidote-populated-src-0.8.3/build.xml:202: Compile failed; see the compiler error output for details.

Total time: 1 second</pre>

xtreemfs
<pre>    [mkdir] Created dir: /build/source/java/foundation/build/classes

-pre-compile:

-compile-depend:

-do-compile:
    [mkdir] Created dir: /build/source/java/foundation/build/empty
    [mkdir] Created dir: /build/source/java/foundation/build/generated-sources
    [javac] Compiling 75 source files to /build/source/java/foundation/build/classes
    [javac] warning: [options] bootstrap class path not set in conjunction with -source 6
    [javac] error: Source option 6 is no longer supported. Use 8 or later.
    [javac] error: Target option 6 is no longer supported. Use 8 or later.

BUILD FAILED
/build/source/java/foundation/nbproject/build-impl-1.6.5.xml:345: The following error occurred while executing this line:
/build/source/java/foundation/nbproject/build-impl-1.6.5.xml:163: Compile failed; see the compiler error output for details.

Total time: 1 second
make: *** [Makefile:316: foundation] Error 1</pre>
