From: "srounce" <srounce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gmsh
Date: Thu, 02 Jan 2025 13:56:56 +0000
Message-ID: <370244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370244
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build `gmsh`

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vdymgr2lf2z1r579ilrrzvblaj52h6wa-gmsh-4.13.1-source.tgz
source root is gmsh-4.13.1-source
setting SOURCE_DATE_EPOCH to timestamp 1716584722 of file gmsh-4.13.1-source/doc/texinfo/version.texi
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/1qksqfpisxj5p9lgskn0wrv1k46zgfzl-fix-python.patch
patching file api/gmsh.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/share/doc/gmsh -DCMAKE_INSTALL_INFODIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ch33pi6zmfy80f01aasf7c7jqc6wxggv-gfortran-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/ch33pi6zmfy80f01aasf7c7jqc6wxggv-gfortran-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/ch33pi6zmfy80f01aasf7c7jqc6wxggv-gfortran-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1 -DENABLE_BUILD_SHARED=ON -DENABLE_BUILD_DYNAMIC=ON -DENABLE_OPENMP=ON
CMake Deprecation Warning at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The CXX compiler identification is GNU 14.2.1
-- The C compiler identification is GNU 14.2.1
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ch33pi6zmfy80f01aasf7c7jqc6wxggv-gfortran-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ch33pi6zmfy80f01aasf7c7jqc6wxggv-gfortran-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of size_t
-- Check size of size_t - done
-- Found 64Bit
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
-- Found OpenMP
-- Found Eigen[contrib]
-- Found Mesh
-- Found Solver
-- Found Post
-- Found Plugins
-- Found Parser
CMake Warning (dev) at /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/FindOpenGL.cmake:415 (message):
  Policy CMP0072 is not set: FindOpenGL prefers GLVND by default when
  available.  Run "cmake --help-policy CMP0072" for policy details.  Use the
  cmake_policy command to set the policy and suppress this warning.

  FindOpenGL found both a legacy GL library:

    OPENGL_gl_LIBRARY: /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0/lib/libGL.so

  and GLVND libraries for OpenGL and GLX:

    OPENGL_opengl_LIBRARY: /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0/lib/libOpenGL.so
    OPENGL_glx_LIBRARY: /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0/lib/libGLX.so

  OpenGL_GL_PREFERENCE has not been set to "GLVND" or "LEGACY", so for
  compatibility with CMake 3.10 and below the legacy GL library will be used.
Call Stack (most recent call first):
  /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/FindFLTK.cmake:87 (find_package)
  CMakeLists.txt:648 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found OpenGL: /nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0/lib/libOpenGL.so
-- Found X11: /nix/store/h6xil473xysi4lp6xr3mnwcfdd9nsr1b-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10/lib/libX11.so;/nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/nlqind4szw3amcmhgy4pd2n0894558gg-libX11-1.8.10/lib/libX11.so;/nix/store/r87iqz07igmwfvb12mgr6rmpb6353ys4-libXext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- Found FLTK: /nix/store/p2jrzbpbmkvz2b041sihljk0b1x5fv77-fltk-1.3.8/lib/libfltk_images.so;/nix/store/p2jrzbpbmkvz2b041sihljk0b1x5fv77-fltk-1.3.8/lib/libfltk_gl.so;/nix/store/5mb70vg3kdzkyn0zqdgm4f87mdi0yi4i-libglvnd-1.7.0/lib/libGL.so;/nix/store/p2jrzbpbmkvz2b041sihljk0b1x5fv77-fltk-1.3.8/lib/libfltk.so
-- Found Fltk
-- Found ONELAB
-- Found ONELABMetamodel
-- Found JPEG: /nix/store/jiiih03zpspc2lgcihz79yq0gd28zqqv-libjpeg-turbo-3.0.4/lib/libjpeg.so (found version "62")
-- Found Jpeg
-- Found ZLIB: /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found Zlib
-- Found PNG: /nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43/lib/libpng.so (found version "1.6.43")
-- Found Png
-- Found Mpeg
-- Found OpenGL
-- Found ANN[contrib]
-- Found ALGLIB[contrib]
-- Found Cairo
-- Found DIntegration
-- Found Kbipack
-- GMP not found: Kbipack uses long int
-- Found MathEx[contrib]
-- Found TinyXML2[contrib]
-- Found Metis[contrib]
-- Found TetGen/BR
-- Found Voro++[contrib]
-- Found OptHom
-- Found DomHex
-- Found QuadTri
-- Found Blossom
-- Found Nii2mesh
-- Found Untangle
-- Found Netgen
-- Found Bamg
-- Found Hxt
-- Found QuadMeshingTools
-- Found WinslowUntangler
-- Could NOT find HDF5 (missing: HDF5_LIBRARIES HDF5_INCLUDE_DIRS) (found version "")
-- HDF5 not found
-- Found Gmm[contrib]
-- Found OpenCASCADE version 7.8.1 in /nix/store/ajr6g78fw3nbn902lbvzlqc2y4w9qylb-opencascade-occt-7.8.1/include/opencascade
-- Found Freetype: /nix/store/6h3h8437bqlcc54awn05jpswgps35j5r-freetype-2.13.3/lib/libfreetype.so (found version "2.13.3")
-- Found OpenCASCADE-CAF
-- Found OpenCASCADE
-- Looking for vsnprintf
-- Looking for vsnprintf - found
-- Looking for sys/socket.h
-- Looking for sys/socket.h - found
-- Check size of socklen_t
-- Check size of socklen_t - done
-- Check size of intptr_t
-- Check size of intptr_t - done
-- Looking for dlfcn.h
-- Looking for dlfcn.h - found
-- Found Dlopen
-- Looking for linux/joystick.h
-- Looking for linux/joystick.h - found
-- Found LinuxJoystick
-- Performing Test WALL
-- Performing Test WALL - Success
-- Performing Test WCAST
-- Performing Test WCAST - Failed
-- Performing Test WDEPREC
-- Performing Test WDEPREC - Success
-- Performing Test WIND
-- Performing Test WIND - Success
-- Performing Test WATTR
-- Performing Test WATTR - Success
-- Performing Test WUNUSED
-- Performing Test WUNUSED - Success
-- Performing Test NOWARN
-- Performing Test NOWARN - Success
-- Performing Test NOOPT
-- Performing Test NOOPT - Success
-- Excluding symbols from bundled static libraries
-- 
-- Gmsh 4.13.1 has been configured for Linux64-sdk
-- 
--  * Build options: 64Bit ALGLIB[contrib] ANN[contrib] Bamg Blossom Cairo DIntegration Dlopen DomHex Eigen[contrib] Fltk Gmm[contrib] Hxt Jpeg Kbipack LinuxJoystick MathEx[contrib] Mesh Metis[contrib] Mpeg Netgen Nii2mesh ONELAB ONELABMetamodel OpenCASCADE OpenCASCADE-CAF OpenGL OpenMP OptHom Parser Plugins Png Post QuadMeshingTools QuadTri Solver TetGen/BR TinyXML2[contrib] Untangle Voro++[contrib] WinslowUntangler Zlib
--  * Build type: Release
--  * C compiler: /nix/store/ch33pi6zmfy80f01aasf7c7jqc6wxggv-gfortran-wrapper-14-20241116/bin/gcc
--  * C++ compiler: /nix/store/ch33pi6zmfy80f01aasf7c7jqc6wxggv-gfortran-wrapper-14-20241116/bin/g++
--  * Install prefix: /nix/store/w107dcj22wnkpndvg1hyzx9hvb2xygy7-gmsh-4.13.1
-- 
-- Configuring done (6.3s)
-- Generating done (0.7s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/gmsh-4.13.1-source/build
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
[  0%] Building CXX object CMakeFiles/shared.dir/src/common/GmshMessage.cpp.o
[  0%] Building CXX object CMakeFiles/shared.dir/src/common/GmshGlobal.cpp.o
[  0%] Building CXX object CMakeFiles/shared.dir/src/common/gmshPopplerWrapper.cpp.o

<SNIP>

[ 56%] Building C object CMakeFiles/shared.dir/contrib/metis/GKlib/rw.c.o
[ 56%] Building C object CMakeFiles/shared.dir/contrib/metis/GKlib/seq.c.o
[ 56%] Building C object CMakeFiles/shared.dir/contrib/metis/GKlib/sort.c.o
[ 56%] Building C object CMakeFiles/shared.dir/contrib/metis/GKlib/timers.c.o
[ 56%] Building C object CMakeFiles/shared.dir/contrib/metis/GKlib/string.c.o
sh-4.13.1-source/contrib/metis/GKlib/string.c:e':
sh-4.13.1-source/contrib/metis/GKlib/string.c:506:7:plicit declaration of function 'eean 'el#index-Wimplicit-function-declaration-Wimplicit-function-declaration]
  506 |   if (e/%d/%Y %H:%M:%S", &time) == NULL)
      |       
      |       e
make[2]: *** [CMakeFiles/shared.dir/build.make:6558: CMakeFiles/shared.dir/contrib/metis/GKlib/string.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:774: CMakeFiles/shared.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

(none listed)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370244
