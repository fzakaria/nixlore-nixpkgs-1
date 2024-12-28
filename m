From: "acristoffers" <acristoffers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ledger
Date: Sat, 28 Dec 2024 16:24:19 +0000
Message-ID: <368855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368855
X-GitHub-Login: acristoffers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build ledger

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/z3yz2151qpmcami5jm8ql9565blqp89k-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/share/doc/ledger -DCMAKE_INSTALL_INFODIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/1yg9fwb5ca920l7ay57192mh7kjndfj1-ledger-3.3.2-dev/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1yg9fwb5ca920l7ay57192mh7kjndfj1-ledger-3.3.2-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/c9w7l3z7r1fi8f2rivbwws7zlb0h4i41-ledger-3.3.2 -DCMAKE_INSTALL_LIBDIR=lib -DBUILD_DOCS:BOOL=ON -DUSE_PYTHON:BOOL=OFF -DUSE_GPGME:BOOL=OFF
CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find Python (missing: Python_EXECUTABLE Interpreter) 
CMake Warning (dev) at CMakeLists.txt:92 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found Boost: /nix/store/f0qbspim8mzycf2df88sqvvmfnd7yxxj-boost-1.86.0-dev/lib/cmake/Boost-1.86.0/BoostConfig.cmake (found suitable version "1.86.0", minimum required is "1.49.0") found components: date_time filesystem system iostreams regex unit_test_framework nowide
-- Looking for getpwuid
-- Looking for getpwuid - found
-- Looking for getpwnam
-- Looking for getpwnam - found
-- Looking for ioctl
-- Looking for ioctl - found
-- Looking for isatty
-- Looking for isatty - found
-- Performing Test UNIX_PIPES_COMPILES
-- Performing Test UNIX_PIPES_COMPILES - Success
-- Performing Test BOOST_REGEX_UNICODE_RUNS
-- Performing Test BOOST_REGEX_UNICODE_RUNS - Failed
-- Looking for readline in edit
-- Looking for readline in edit - found
-- Performing Test HAVE_WORKING_UTFCPP
-- Performing Test HAVE_WORKING_UTFCPP - Success
CMake Warning at doc/CMakeLists.txt:52 (message):
  Could not find texi2pdf or tex.  PDF version of documentation will not be
  built.


-- Configuring done (10.9s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
[  3%] Building CXX object src/CMakeFiles/libledger.dir/stats.cc.o
[  4%] Building CXX object src/CMakeFiles/libledger.dir/csv.cc.o
[  3%] Building CXX object src/CMakeFiles/libledger.dir/generate.cc.o
[  6%] Building CXX object src/CMakeFiles/libledger.dir/emacs.cc.o
[  8%] Building CXX object src/CMakeFiles/libledger.dir/convert.cc.o
[  9%] Building CXX object src/CMakeFiles/libledger.dir/output.cc.o
[ 11%] Building CXX object src/CMakeFiles/libledger.dir/ptree.cc.o
[ 12%] Building CXX object src/CMakeFiles/libledger.dir/precmd.cc.o
[ 16%] Building CXX object src/CMakeFiles/libledger.dir/draft.cc.o
[ 16%] Building CXX object src/CMakeFiles/libledger.dir/print.cc.o
[ 17%] Building CXX object src/CMakeFiles/libledger.dir/chain.cc.o
[ 19%] Building CXX object src/CMakeFiles/libledger.dir/filters.cc.o
In file included from /build/source/src/emacs.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:146: src/CMakeFiles/libledger.dir/emacs.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /build/source/src/chain.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:216: src/CMakeFiles/libledger.dir/chain.cc.o] Error 1
In file included from /build/source/src/generate.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /build/source/src/csv.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /build/source/src/ptree.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:90: src/CMakeFiles/libledger.dir/generate.cc.o] Error 1
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:104: src/CMakeFiles/libledger.dir/csv.cc.o] Error 1
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:160: src/CMakeFiles/libledger.dir/ptree.cc.o] Error 1
In file included from /build/source/src/stats.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:76: src/CMakeFiles/libledger.dir/stats.cc.o] Error 1
In file included from /build/source/src/precmd.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:202: src/CMakeFiles/libledger.dir/precmd.cc.o] Error 1
In file included from /build/source/src/output.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from /build/source/src/convert.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:188: src/CMakeFiles/libledger.dir/output.cc.o] Error 1
In file included from /build/source/src/draft.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:118: src/CMakeFiles/libledger.dir/convert.cc.o] Error 1
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:132: src/CMakeFiles/libledger.dir/draft.cc.o] Error 1
In file included from /build/source/src/filters.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:230: src/CMakeFiles/libledger.dir/filters.cc.o] Error 1
In file included from /build/source/src/print.cc:32:
/build/source/build/system.hh:147:10: fatal error: boost/filesystem/convenience.hpp: No such file or directory
  147 | #include <boost/filesystem/convenience.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [src/CMakeFiles/libledger.dir/build.make:174: src/CMakeFiles/libledger.dir/print.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:209: src/CMakeFiles/libledger.dir/all] Error 2
make: *** [Makefile:166: all] Error 2
```
## Additional context

Using nixpkgs-unstable.

## Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/alan/.nix-defexpr/channels/nixos`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368855
