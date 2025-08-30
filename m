From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Sat, 30 Aug 2025 19:54:23 +0000
Message-ID: <401257.c3239509489@nixpkgs.nixlore.dev>
In-Reply-To: <401257@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#issuecomment-3239509489
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 401257`
Commit: [`340342a2207b6bdb64a3b28c41b13b48bf84b0bf`](https://github.com/NixOS/nixpkgs/commit/340342a2207b6bdb64a3b28c41b13b48bf84b0bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/340342a2207b6bdb64a3b28c41b13b48bf84b0bf..pull/401257/head))
Merge: [`609201260fac963ea70239703bde15234ae87f18`](https://github.com/NixOS/nixpkgs/commit/609201260fac963ea70239703bde15234ae87f18)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/17344461443

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :x: 2 packages failed to build:

- giac-with-xcas
- lmms

  :white_check_mark: 125 packages built:

- afterstep
- afterstep.man
- alsa-tools
- ardopc
- bespokesynth
- bespokesynth-with-vst2
- butt
- crowbar
- crowbar.dist
- csound
- dillo
- dillo-plus
- dillo.doc
- dillo.man
- ensemble-chorus
- eureka-editor
- faust2csound
- flamp
- fldigi
- fllog
- flmsg
- flpsed
- flrig
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- fltrator
- flwrap
- freecad
- gama
- giada
- gmsh
- jupyter-all
- jwm-settings-manager
- limesuiteWithGui
- liquidwar
- minc_widgets
- mirtk
- mup
- nemu
- nestopia-ue
- new-session-manager
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- openems
- paulstretch
- python312Packages.gmsh
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python313Packages.gmsh
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- rakarrack
- seaview
- solfege
- tigervnc
- virtualgl
- virtualglLib
- vpv
- xautoclick
- xdiskusage
- yoshimi
- zynaddsubfx-fltk
- zynaddsubfx-fltk.doc

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- csound-qt

  :x: 1 package failed to build:

- giac-with-xcas

  :white_check_mark: 125 packages built:

- afterstep
- afterstep.man
- alsa-tools
- ardopc
- bespokesynth
- bespokesynth-with-vst2
- bumblebee
- butt
- crowbar
- crowbar.dist
- csound
- dillo
- dillo-plus
- dillo.doc
- dillo.man
- ensemble-chorus
- eureka-editor
- faust2csound
- flamp
- fldigi
- fllog
- flmsg
- flpsed
- flrig
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- fltrator
- flwrap
- freecad
- gama
- giada
- gmsh
- jupyter-all
- jwm-settings-manager
- limesuiteWithGui
- liquidwar
- minc_widgets
- mirtk
- mup
- nemu
- nestopia-ue
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.image-acquisition
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- openems
- paulstretch
- python312Packages.gmsh
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python313Packages.gmsh
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- rakarrack
- seaview
- solfege
- tigervnc
- virtualgl
- virtualglLib
- vpv
- xautoclick
- xdiskusage
- yoshimi
- zynaddsubfx-fltk
- zynaddsubfx-fltk.doc

---
### `x86_64-darwin` (sandbox = true)

  :x: 55 packages failed to build:

- dillo-plus
- gama
- jupyter-all
- octave
- octaveFull
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- python312Packages.gmsh

  :white_check_mark: 14 packages built:

- dillo
- dillo.doc
- dillo.man
- fldigi
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- gmsh
- python313Packages.gmsh

---

Error logs: `x86_64-darwin`

dillo-plus
<pre>Making all in lout
make[1]: Entering directory &#x27;/nix/build/nix-build-dillo-plus-3.3.0-unstable-2025-01-18.drv-7251-1427508248/source/lout&#x27;
clang++ -I. -I.. -I/usr/local/include -g -O2 -DD_DNS_THREADED -D_REENTRANT -DHAVE_CONFIG -D_THREAD_SAFE -Wall -W -Wno-unused-parameter -Waggregate-return -Wl,--no-as-needed -fno-rtti -fno-exceptions -c container.cc
clang++: warning: -Wl,--no-as-needed: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
In file included from container.cc:23:
In file included from ./container.hh:4:
In file included from ./object.hh:7:
./misc.hh:384:13: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  384 |       this-&gt;arrayExtra = NULL;
      |       ~~~~  ^
./misc.hh:388:21: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |               ~~~~  ^
./misc.hh:388:35: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |                                 ~ ^
3 errors generated.
make[1]: *** [Makefile:10: container.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-build-dillo-plus-3.3.0-unstable-2025-01-18.drv-7251-1427508248/source/lout&#x27;
make: *** [Makefile:5: all] Error 2</pre>

octave
<pre>checking for dummy main to link with Fortran 77 libraries... none
checking for Fortran 77 name-mangling scheme... lower case, underscore, no extra underscore
configure: defining FFLAGS to be -g -O2
configure: defining FPICFLAG to be -fPIC
configure: defining CPICFLAG to be -fPIC
configure: defining CXXPICFLAG to be -fPIC
configure: defining SH_LDFLAGS to be -dynamiclib -single_module
configure: defining DL_LDFLAGS to be -bundle -undefined dynamic_lookup -bind_at_load
configure: defining MKOCTFILE_DL_LDFLAGS to be -bundle -undefined dynamic_lookup -bind_at_load
configure: defining NO_OCT_FILE_STRIP to be true
configure: defining TEMPLATE_AR to be ar
configure: defining TEMPLATE_ARFLAGS to be cr
configure: defining library_path_var to be DYLD_LIBRARY_PATH
checking size of int... 4
checking size of void *... 8
checking whether using STL from LLVM or Apple... yes
checking for a sed that does not truncate output... /nix/store/yps6adxhn723bfh2nzjiqj5v8kg6x56p-gnused-4.9/bin//sed
checking whether clang is Clang... yes
checking whether pthreads work with &quot;-pthread&quot; and &quot;-lpthread&quot;... yes
checking whether Clang needs flag to prevent &quot;argument unused&quot; warning when linking with -pthread... </pre>

python312Packages.gmsh
<pre>[ 95%] Built target t7_cpp
[ 95%] Building CXX object CMakeFiles/x1_cpp.dir/tutorials/c++/x1.cpp.o
[ 96%] Linking CXX executable t8_cpp
[ 96%] Built target t8_cpp
[ 96%] Building CXX object CMakeFiles/x2_cpp.dir/tutorials/c++/x2.cpp.o
[ 96%] Linking CXX executable t9_cpp
[ 96%] Linking CXX executable x1_cpp
[ 96%] Built target t9_cpp
[ 96%] Building CXX object CMakeFiles/x3_cpp.dir/tutorials/c++/x3.cpp.o
[ 96%] Built target x1_cpp
[ 96%] Building CXX object CMakeFiles/x4_cpp.dir/tutorials/c++/x4.cpp.o
[ 96%] Linking CXX executable x2_cpp
[ 96%] Built target x2_cpp
[ 97%] Linking CXX executable x3_cpp
[ 97%] Building CXX object CMakeFiles/x5_cpp.dir/tutorials/c++/x5.cpp.o
[ 97%] Linking CXX executable x4_cpp
[ 97%] Built target x3_cpp
[ 97%] Built target x4_cpp
[ 97%] Building CXX object CMakeFiles/x6_cpp.dir/tutorials/c++/x6.cpp.o
[ 97%] Building CXX object CMakeFiles/x7_cpp.dir/tutorials/c++/x7.cpp.o</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 55 packages failed to build:

- dillo-plus
- gama
- jupyter-all
- octave
- octaveFull
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.financial
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- python312Packages.gmsh

  :white_check_mark: 15 packages built:

- dillo
- dillo.doc
- dillo.man
- flamp
- fldigi
- fltk (fltk13)
- fltk-minimal (fltk13-minimal)
- fltk.bin (fltk13.bin)
- fltk.doc (fltk13.doc)
- fltk14
- fltk14-minimal
- fltk14.bin
- fltk14.doc
- gmsh
- python313Packages.gmsh

---

Error logs: `aarch64-darwin`

dillo-plus
<pre>Making all in lout
make[1]: Entering directory &#x27;/nix/build/nix-build-dillo-plus-3.3.0-unstable-2025-01-18.drv-4918-1790877087/source/lout&#x27;
clang++ -I. -I.. -I/usr/local/include -g -O2 -DD_DNS_THREADED -D_REENTRANT -DHAVE_CONFIG -D_THREAD_SAFE -Wall -W -Wno-unused-parameter -Waggregate-return -Wl,--no-as-needed -fno-rtti -fno-exceptions -c container.cc
clang++: warning: -Wl,--no-as-needed: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
In file included from container.cc:23:
In file included from ./container.hh:4:
In file included from ./object.hh:7:
./misc.hh:384:13: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  384 |       this-&gt;arrayExtra = NULL;
      |       ~~~~  ^
./misc.hh:388:21: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |               ~~~~  ^
./misc.hh:388:35: error: no member named &#x27;arrayExtra&#x27; in &#x27;NotSoSimpleVector&lt;T&gt;&#x27;
  388 |       memcpy (this-&gt;arrayExtra, o.arrayExtra, sizeof (T) * numExtra);
      |                                 ~ ^
3 errors generated.
make[1]: *** [Makefile:10: container.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-build-dillo-plus-3.3.0-unstable-2025-01-18.drv-4918-1790877087/source/lout&#x27;
make: *** [Makefile:5: all] Error 2</pre>

octave
<pre>configure: WARNING:

I didn&#x27;t find icotool, but it&#x27;s only a problem if you need to
reconstruct octave-logo.ico, which is the case if you&#x27;re building from
VCS sources.

checking for rsvg-convert... no
configure: WARNING:

I didn&#x27;t find rsvg-convert, but it&#x27;s only a problem if you need to
reconstruct octave-logo-*.png, which is the case if you&#x27;re building
from VCS sources.

checking whether the compiler supports GNU C++... yes
checking whether clang++ accepts -g... yes
checking for clang++ option to enable C++11 features... none needed
checking dependency style of clang++... none
checking how to run the C++ preprocessor... clang++ -E
checking whether clang++ supports C++17 features by default... yes
checking whether std::pmr::polymorphic_allocator is available... </pre>

python312Packages.gmsh
<pre>[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/mystring.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/parthreads.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/dynamicmem.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/ngexception.cpp.o
[ 77%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/general/profiler.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/linalg/densemat.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/linalg/polynomial.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/linalg/bfgs.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/linalg/linopt.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/linalg/linsearch.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/gprim/geom2d.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/gprim/geom3d.cpp.o
[ 78%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/gprim/geomtest3d.cpp.o
[ 79%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/gprim/adtree.cpp.o
[ 79%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/gprim/transform3d.cpp.o
[ 79%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/gprim/geomfuncs.cpp.o
[ 79%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/meshing/meshclass.cpp.o
[ 79%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/meshing/adfront2.cpp.o
[ 79%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/meshing/adfront3.cpp.o
[ 79%] Building CXX object CMakeFiles/shared.dir/contrib/Netgen/libsrc/meshing/geomsearch.cpp.o</pre>
