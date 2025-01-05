From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: t4kcommon
Date: Sun, 05 Jan 2025 16:08:36 +0000
Message-ID: <371170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371170
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *t4kcommon*

(dependency for `tuxtype`)

## Build log

Build Log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/vpqmq5rs23lpz8ykkgzznpw4593qwl7k-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/xz08154phwaxsagkj2is0dlfy3d0z24h-libpng16.patch
patching file src/t4k_loaders.c
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/share/doc/t4kcommon -DCMAKE_INSTALL_INFODIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/xcn9p4xxfbvlkpah7pwchpav4ab9d135-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/wclxkzjvz5wfzxd7gv47s3hmvjy3n5c4-t4kcommon-0.1.1
[0mCMake Deprecation Warning at CMakeLists.txt:5 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

[0m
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
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found SDL: /nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/lib/libSDL.so (found version "1.2.15")
-- Found SDL_image: /nix/store/yjf1laig0ac92ia003qzai3ijkpy3anm-SDL_image-1.2.12/lib/libSDL_image.so (found version "1.2.12")
-- Found SDL_mixer: /nix/store/v5vz14va56a3rjkhms2q1c3hzki15cg0-SDL_mixer-1.2.12/lib/libSDL_mixer.so (found version "1.2.12")
-- Found SDL_ttf: /nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/lib/libSDL_ttf.so (found version "2.0.11")
-- Found ZLIB: /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1/lib/libz.so (found version "1.3.1")
-- Found PNG: /nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43/lib/libpng.so (found version "1.6.43")
[33mCMake Warning (dev) at /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:441 (message):
  The package name passed to `find_package_handle_standard_args` (PkgConfig)
  does not match the name of the calling package (RSVG).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/FindPkgConfig.cmake:114 (find_package_handle_standard_args)
  cmake-modules/FindRSVG.cmake:15 (include)
  CMakeLists.txt:35 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Found PkgConfig: /nix/store/0d4m43yp69lrm8imxbqgl9zxjwwz52jw-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'librsvg-2.0'
--   Found librsvg-2.0, version 2.58.3
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Checking for module 'cairo'
--   Found cairo, version 1.18.2
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
Package expat was not found in the pkg-config search path.
Perhaps you should add the directory containing `expat.pc'
to the PKG_CONFIG_PATH environment variable
Package 'expat', required by 'fontconfig', not found
-- Found SDL_net: /nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/lib/libSDL_net.so (found version "1.2.8")
[0mSDL_Pango:  NO[0m
[0mCMake Deprecation Warning at src/CMakeLists.txt:5 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

[0m
-- Looking for scandir
-- Looking for scandir - found
-- Looking for alphasort
-- Looking for alphasort - found
-- Looking for error.h
-- Looking for error.h - found
-- Looking for search.h
-- Looking for search.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Found LibXml2: /nix/store/f1arw96zb04zn4zh0ycp0vpiz5ampgkz-libxml2-2.13.5/lib/libxml2.so (found version "2.13.5")
-- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE) 
-- Could NOT find LATEX (missing: LATEX_COMPILER) 
-- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST
-- Performing Test ICONV_SECOND_ARGUMENT_IS_CONST - Failed
-- Found Iconv: /nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib/libc.so
[0mLooking for iconv...NOT found![0m
-- Performing Test HAVE_GNU_SOURCE
-- Performing Test HAVE_GNU_SOURCE - Success
-- Looking for include file sys/types.h
-- Looking for include file sys/types.h - found
-- Looking for include file stddef.h
-- Looking for include file stddef.h - found
-- Looking for include file inttypes.h
-- Looking for include file inttypes.h - found
-- Looking for include file unistd.h
-- Looking for include file unistd.h - found
-- Looking for snprintf
-- Looking for snprintf - found
-- Looking for asprintf
-- Looking for asprintf - found
-- Looking for wprintf
-- Looking for wprintf - not found
-- Performing Test HAVE_POSIX_PRINTF
-- Performing Test HAVE_POSIX_PRINTF - Success
-- Looking for LC_MESSAGES
-- Looking for LC_MESSAGES - found
-- Looking for fcntl
-- Looking for fcntl - found
-- Looking for stpcpy
-- Looking for stpcpy - found
-- Looking for mempcpy
-- Looking for mempcpy - found
-- Looking for getcwd
-- Looking for getcwd - found
-- Looking for alloca
-- Looking for alloca - found
-- Performing Test HAVE_INTTYPES_H_WITH_UINTMAX
-- Performing Test HAVE_INTTYPES_H_WITH_UINTMAX - Success
-- Performing Test HAVE_STDINT_H_WITH_UINTMAX
-- Performing Test HAVE_STDINT_H_WITH_UINTMAX - Success
-- Check size of intmax_t
-- Check size of intmax_t - done
-- Check size of uintmax_t
-- Check size of uintmax_t - done
-- LINEBREAK_BINARY_DIR was previously set to /build/source/build/src/linebreak
-- LINEBREAK_SOURCE_DIR was previously set to /build/source/src/linebreak
[33mCMake Warning (dev) at src/linebreak/CMakeLists.txt:78 (target_link_libraries):
  Cannot specify link libraries for target "linebreak" which is not built by
  this project.

  CMake does not support this but it used to work accidentally and is being
  allowed for compatibility.

  Policy CMP0016 is not set: target_link_libraries() reports error if its
  only argument is not a target.  Run "cmake --help-policy CMP0016" for
  policy details.  Use the cmake_policy command to set the policy and
  suppress this warning.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Configuring done (5.3s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32 SHELL=/nix/store/5mh7kaj2fyv8mk4sfq1brwxgc02884wi-bash-5.2p37/bin/bash
[  2%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/linebreak.c.o[0m
[  5%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u16-mbtouc-unsafe-aux.c.o[0m
[  8%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u16-mbtouc-aux.c.o[0m
[ 11%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u8-mbtouc-unsafe.c.o[0m
[ 13%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u16-mbtouc.c.o[0m
[ 16%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u16-mbtouc-unsafe.c.o[0m
[ 19%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u8-mbtouc-aux.c.o[0m
[ 22%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u8-uctomb-aux.c.o[0m
[ 27%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u8-mbtouc.c.o[0m
[ 27%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u8-mbtouc-unsafe-aux.c.o[0m
[ 30%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/uniwidth/width.c.o[0m
[ 33%] [32mBuilding C object src/linebreak/CMakeFiles/linebreak.dir/unistr/u8-uctomb.c.o[0m
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K<command-line>:[m[K [01;35m[Kwarning: [m[Kmissing terminating " character
[01m[K/build/source/src/linebreak/linebreak.c:[m[K In function '[01m[Ku8_possible_linebreaks[m[K':
[01m[K/build/source/src/linebreak/linebreak.c:163:19:[m[K [01;31m[Kerror: [m[Kimplicit declaration of function '[01m[Ku8_mbtouc_unsafe[m[K' [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration]8;;[m[K]
  163 |       int count = [01;31m[Ku8_mbtouc_unsafe[m[K (&uc, s, s_end - s);
      |                   [01;31m[K^~~~~~~~~~~~~~~~[m[K
make[2]: *** [src/linebreak/CMakeFiles/linebreak.dir/build.make:76: src/linebreak/CMakeFiles/linebreak.dir/linebreak.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:159: src/linebreak/CMakeFiles/linebreak.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
## Additional context

Broken somwehere between 7cc0bff31a3a705d3ac4fdceb030a17239412210 and 3f0036916daca9836ba2c3f236b0ae051949a0a8
almost certainly because of the upgrade to gcc14.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05.git.61253596816c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/aij/unstable`

## Notify maintainers

@aanderse

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371170
