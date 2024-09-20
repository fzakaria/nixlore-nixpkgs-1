From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hikounomizu @ 1.0.1 on Darwin
Date: Fri, 20 Sep 2024 18:23:56 +0000
Message-ID: <343325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343325
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On Darwin, `nix-build -A hikounomizu`

### Build log
```
this derivation will be built:
  /nix/store/av2bjk09spwwd6m26vn8dvl9blqi3wmy-hikounomizu-1.0.1.drv
building '/nix/store/av2bjk09spwwd6m26vn8dvl9blqi3wmy-hikounomizu-1.0.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/zmhfbk1s31rzyqf0b23rrcljl7grsk7q-hikounomizu-1.0.1-src.tar.bz2
source root is hikounomizu-1.0.1
setting SOURCE_DATE_EPOCH to timestamp 1697400811 of file hikounomizu-1.0.1/datasrc/gfx/arenas/scalae.svgz
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/share/doc/hikounomizu -DCMAKE_INSTALL_INFODIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/strip -DCMAKE_RANLIB=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/ranlib -DCMAKE_AR=/nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1
-- The C compiler identification is Clang 16.0.6
-- The CXX compiler identification is Clang 16.0.6
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/g694qc6kxcl6p74n18aq81ry1wvzxfm3-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'libenet'
--   Found libenet, version 1.3.18
-- Found OpenGL: /nix/store/cfsk4wrb6s78h0in2g1fs9i41vlsfv1z-apple-framework-OpenGL-11.0.0/Library/Frameworks/OpenGL.framework
-- Found Freetype: /nix/store/sv68ps7xib02fxjnfb8w2k428j0lidja-freetype-2.13.2/lib/libfreetype.dylib (found version "2.13.2")
-- Checking for module 'sdl2'
--   Found sdl2, version 2.30.6
-- Checking for module 'SDL2_image>=2.0.0'
--   Found SDL2_image, version 2.8.2
Package Lerc was not found in the pkg-config search path.
Perhaps you should add the directory containing `Lerc.pc'
to the PKG_CONFIG_PATH environment variable
Package 'Lerc', required by 'libtiff-4', not found
Package Lerc was not found in the pkg-config search path.
Perhaps you should add the directory containing `Lerc.pc'
to the PKG_CONFIG_PATH environment variable
Package 'Lerc', required by 'libtiff-4', not found
Package Lerc was not found in the pkg-config search path.
Perhaps you should add the directory containing `Lerc.pc'
to the PKG_CONFIG_PATH environment variable
Package 'Lerc', required by 'libtiff-4', not found
Package Lerc was not found in the pkg-config search path.
Perhaps you should add the directory containing `Lerc.pc'
to the PKG_CONFIG_PATH environment variable
Package 'Lerc', required by 'libtiff-4', not found
-- Checking for module 'openal'
--   Found openal, version 1.23.1
-- Checking for module 'ogg'
--   Found ogg, version 1.3.5
-- Checking for module 'vorbis'
--   Found vorbis, version 1.3.7
-- Checking for module 'vorbisfile'
--   Found vorbisfile, version 1.3.7
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Binary installation path: /nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/bin
-- Data path: /nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/share/hikounomizu
-- Locale path: /nix/store/fgxm2ylb9jf78ybv2hrz0h073hsig1xc-hikounomizu-1.0.1/share/hikounomizu/locale
-- Configuring done (2.1s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /tmp/nix-build-hikounomizu-1.0.1.drv-0/hikounomizu-1.0.1/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j14 SHELL=/nix/store/iafzjk7zbkqaszqfp6n006vvxjrpn4f6-bash-5.2p32/bin/bash
[  0%] Building CXX object CMakeFiles/hikounomizud.dir/src/Tools/BitTools.cpp.o
[  1%] Building CXX object CMakeFiles/hikounomizud.dir/src/Configuration/ServerConfiguration.cpp.o
[  1%] Building CXX object CMakeFiles/hikounomizud.dir/src/server.cpp.o
[  1%] Building CXX object CMakeFiles/hikounomizu.dir/src/Configuration/Configuration.cpp.o
[  2%] Building CXX object CMakeFiles/hikounomizu.dir/src/main.cpp.o
[  2%] Building CXX object CMakeFiles/hikounomizud.dir/src/Configuration/ConfWriter.cpp.o
[  3%] Building CXX object CMakeFiles/hikounomizud.dir/src/Tools/ByteTools.cpp.o
[  4%] Building CXX object CMakeFiles/hikounomizud.dir/src/Tools/ArgumentParser.cpp.o
[  5%] Building CXX object CMakeFiles/hikounomizu.dir/src/Configuration/ConfWriter.cpp.o
[  5%] Building CXX object CMakeFiles/hikounomizud.dir/src/Tools/Timer.cpp.o
[  5%] Building CXX object CMakeFiles/hikounomizud.dir/src/Configuration/ConfReader.cpp.o
[  6%] Building CXX object CMakeFiles/hikounomizud.dir/src/Tools/Log.cpp.o
[  6%] Building CXX object CMakeFiles/hikounomizu.dir/src/Configuration/ConfReader.cpp.o
[  6%] Building CXX object CMakeFiles/hikounomizud.dir/src/Tools/Filesystem.cpp.o
[  7%] Building CXX object CMakeFiles/hikounomizu.dir/src/Tools/BitTools.cpp.o
[  8%] Building CXX object CMakeFiles/hikounomizud.dir/src/Tools/Utf8.cpp.o
[  8%] Building CXX object CMakeFiles/hikounomizud.dir/src/Tools/I18n.cpp.o
In file included from /tmp/nix-build-hikounomizu-1.0.1.drv-0/hikounomizu-1.0.1/src/main.cpp:22:
In file included from /tmp/nix-build-hikounomizu-1.0.1.drv-0/hikounomizu-1.0.1/src/Engines/GameEngine.hpp:24:
In file included from /tmp/nix-build-hikounomizu-1.0.1.drv-0/hikounomizu-1.0.1/src/Screens/CharactersMenu/CharactersMenu.hpp:23:
In file included from /tmp/nix-build-hikounomizu-1.0.1.drv-0/hikounomizu-1.0.1/src/Engines/Resources/SoundBufferManager.hpp:22:
In file included from /tmp/nix-build-hikounomizu-1.0.1.drv-0/hikounomizu-1.0.1/src/Audio/SoundBuffer.hpp:22:
/tmp/nix-build-hikounomizu-1.0.1.drv-0/hikounomizu-1.0.1/src/Audio/AL.hpp:23:14: fatal error: 'OpenAL/al.h' file not found
    #include <OpenAL/al.h>
```
### Notify maintainers

@fgaz

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343325
