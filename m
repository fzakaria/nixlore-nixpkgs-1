From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita-plugin-gmic: fix and enable strictDeps
Date: Sat, 25 Jan 2025 19:57:25 +0000
Message-ID: <376775.c2614081761@nixpkgs.nixlore.dev>
In-Reply-To: <376775@nixpkgs.nixlore.dev>
References: <376775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376775#issuecomment-2614081761
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Build log
```

Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/cwm1rq0frj07hkjw10nxbia98zk1iznv-source
source root is source/gmic-qt
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in translations/filters/csv2ts.sh translations/lrelease.sh
translations/filters/csv2ts.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash"
translations/lrelease.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/doc/gmic-qt -DCMAKE_INSTALL_INFODIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1 -DGMIC_QT_HOST:STRING=krita-plugin -DENABLE_SYSTEM_GMIC:BOOL=FALSE -DKDE_INSTALL_EXECROOTDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1 -DKDE_INSTALL_BINDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/bin -DKDE_INSTALL_SBINDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/sbin -DKDE_INSTALL_LIBDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/lib -DKDE_INSTALL_LIBEXECDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/libexec -DKDE_INSTALL_CMAKEPACKAGEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/lib/cmake -DKDE_INSTALL_INCLUDEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/include -DKDE_INSTALL_LOCALSTATEDIR=/var -DKDE_INSTALL_DATAROOTDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share -DKDE_INSTALL_DATADIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share -DKDE_INSTALL_DOCBUNDLEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/doc/HTML -DKDE_INSTALL_KCFGDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/config.kcfg -DKDE_INSTALL_KCONFUPDATEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/kconf_update -DKDE_INSTALL_KSERVICES5DIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/kservices5 -DKDE_INSTALL_KSERVICETYPES5DIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/kservicetypes5 -DKDE_INSTALL_KXMLGUI5DIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/kxmlgui5 -DKDE_INSTALL_KNOTIFY5RCDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/knotifications5 -DKDE_INSTALL_ICONDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/icons -DKDE_INSTALL_LOCALEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/locale -DKDE_INSTALL_SOUNDDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/sounds -DKDE_INSTALL_TEMPLATEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/templates -DKDE_INSTALL_WALLPAPERDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/wallpapers -DKDE_INSTALL_APPDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/applications -DKDE_INSTALL_DESKTOPDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/desktop-directories -DKDE_INSTALL_MIMEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/mime/packages -DKDE_INSTALL_METAINFODIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/appdata -DKDE_INSTALL_MANDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/man -DKDE_INSTALL_INFODIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/info -DKDE_INSTALL_DBUSDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/dbus-1 -DKDE_INSTALL_DBUSINTERFACEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/dbus-1/interfaces -DKDE_INSTALL_DBUSSERVICEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/dbus-1/services -DKDE_INSTALL_DBUSSYSTEMSERVICEDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/share/dbus-1/system-services -DKDE_INSTALL_SYSCONFDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/etc -DKDE_INSTALL_CONFDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/etc/xdg -DKDE_INSTALL_AUTOSTARTDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/etc/xdg/autostart -DKDE_INSTALL_QTPLUGINDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/lib/qt-5.15.16/plugins -DKDE_INSTALL_PLUGINDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/lib/qt-5.15.16/plugins -DKDE_INSTALL_QMLDIR=/nix/store/fvjnmjlgr9aj3kx0vgmpnhdc2zhljli0-krita-plugin-gmic-3.2.4.1/lib/qt-5.15.16/qml
CMake Warning (dev) at CMakeLists.txt:1 (project):
  cmake_minimum_required() should be called prior to this top-level project()
  call.  Please see the cmake-commands(7) manual for usage documentation of
  both commands.
This warning is for project developers.  Use -Wno-dev to suppress it.

-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using CMake version: 3.31.3
-- Found PkgConfig: /nix/store/q5h7fl6q9rza6q300nnpmf5fgg6c73a6-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
Build type is Release
Building for target host application: krita-plugin
G'MIC path: /build/source/gmic-qt/../src
Found G'MIC repository
Found /build/source/gmic-qt/../src/CImg.h
Found /build/source/gmic-qt/../src/gmic_stdlib_community.h
CImg version is [324]
G'MIC version is [324]
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found ZLIB: /nix/store/zv9shv0566mrq0lvrws448rs52gc56k1-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found PNG: /nix/store/m04yfi9gd23mjlwsarcwz955zbz4fgix-libpng-apng-1.6.43/lib/libpng.so (found version "1.6.43")
-- Found FFTW3_CORE 
-- FFTW core Found Libraries: /nix/store/2x1jhvnwinqnihll40qvflwn4r8y6qxi-fftw-double-3.3.10/lib/libfftw3.so
-- Found FFTW3_THREADS 
-- FFTW threads Found Libraries: /nix/store/2x1jhvnwinqnihll40qvflwn4r8y6qxi-fftw-double-3.3.10/lib/libfftw3_threads.so
-- Performing Test HAVE_FFTW3_THREADS
-- Performing Test HAVE_FFTW3_THREADS - Success
-- FFTW threads Found
-- Could NOT find CURL (missing: CURL_LIBRARY CURL_INCLUDE_DIR) 
-- Found OpenMP_C: -fopenmp (found suitable version "4.5", minimum required is "2.0")
-- Found OpenMP_CXX: -fopenmp (found suitable version "4.5", minimum required is "2.0")
-- Found OpenMP: TRUE (found suitable version "4.5", minimum required is "2.0")
-- G'Mic: using OpenMP 4.5
-- Found X11: /nix/store/b0w4jcxry1hc1yqfg7g6289jc3j7fwnq-xorgproto-2024.1/include
-- Looking for XOpenDisplay in /nix/store/36ybrb8mfqbvq0irggdqhd85iqabfmk9-libX11-1.8.10/lib/libX11.so;/nix/store/ffgbdyv2lwg1ckfqy4hck7sf1s754k5c-libXext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/36ybrb8mfqbvq0irggdqhd85iqabfmk9-libX11-1.8.10/lib/libX11.so;/nix/store/ffgbdyv2lwg1ckfqy4hck7sf1s754k5c-libXext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
Producing translation .qm files
Producing filter translation .qm files
CMake Error at CMakeLists.txt:749 (find_package):
  By not providing "FindECM.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "ECM", but
  CMake did not find one.

  Could not find a package configuration file provided by "ECM" (requested
  version 5.22) with any of the following names:

    ECMConfig.cmake
    ecm-config.cmake

  Add the installation prefix of "ECM" to CMAKE_PREFIX_PATH or set "ECM_DIR"
  to a directory containing one of the above files.  If "ECM" provides a
  separate development package or SDK, be sure it has been installed.


-- Configuring incomplete, errors occurred!
```
