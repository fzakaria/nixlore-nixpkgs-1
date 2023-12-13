From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `sourcekit-lsp`
Date: Wed, 13 Dec 2023 14:54:42 +0000
Message-ID: <273994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273994
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *soucekit-lsp*

### Build log
```
Running phase: unpackPhase
unpacking source archive /nix/store/1iniilvzay99l032ydbxzjd9mdd43a5m-swift-tools-support-core-ac4871e
source root is swift-tools-support-core-ac4871e
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/share/doc/SwiftTSC -DCMAKE_INSTALL_INFODIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/include -DCMAKE_INSTALL_SBINDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/5ymslh39n1p2d051x9dskhnsmzc84j1q-clang-wrapper-15.0.7/bin/strip -DCMAKE_RANLIB=/nix/store/5ymslh39n1p2d051x9dskhnsmzc84j1q-clang-wrapper-15.0.7/bin/ranlib -DCMAKE_AR=/nix/store/5ymslh39n1p2d051x9dskhnsmzc84j1q-clang-wrapper-15.0.7/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/mzc2n95lwfbryiksy3f1mg441qwq6h4l-swift-tools-support-core -DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON 
-- The C compiler identification is Clang 15.0.7
-- The Swift compiler identification is Apple 5.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/5ymslh39n1p2d051x9dskhnsmzc84j1q-clang-wrapper-15.0.7/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working Swift compiler: /nix/store/apr9hkdvash0hnhy49g4gw1llnp7q1ll-swift-wrapper-5.8/bin/swiftc
-- Check for working Swift compiler: /nix/store/apr9hkdvash0hnhy49g4gw1llnp7q1ll-swift-wrapper-5.8/bin/swiftc - works
-- Configuring done (2.3s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_CXX_COMPILER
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
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/swift-tools-support-core-ac4871e/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
build flags: -j48
[1/6] Building C object Sources/TSCclibc/CMakeFiles/TSCclibc.dir/libc.c.o
[2/6] Building C object Sources/TSCclibc/CMakeFiles/TSCclibc.dir/process.c.o
[3/6] Linking C static library lib/libTSCclibc.a
[4/6] Linking Swift shared library lib/libTSCLibc.so
[5/6] Linking Swift shared library lib/libTSCBasic.so
FAILED: lib/libTSCBasic.so Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Await.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/ByteString.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CStringArray.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CacheableSequence.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Closable.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CodableResult.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CollectionAlgorithms.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CollectionExtensions.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Condition.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/DeltaAlgorithm.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/DiagnosticsEngine.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/DictionaryExtensions.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/DictionaryLiteralExtensions.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/EditDistance.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/FileInfo.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/FileSystem.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/GraphAlgorithms.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/HashAlgorithms.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/JSON.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/JSONMapper.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/KeyedPair.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/LazyCache.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Lock.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/OSLog.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/ObjectIdentifierProtocol.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/OrderedDictionary.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/OrderedSet.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/WritableByteStream.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Path.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/PathShims.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Process.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/ProcessEnv.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/ProcessSet.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/RegEx.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Result.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/SortedArray.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/StringConversions.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/SynchronizedQueue.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/TemporaryFile.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/TerminalController.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Thread.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Tuple.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/misc.swift.o swift/TSCBasic.swiftmodule 
: && /nix/store/apr9hkdvash0hnhy49g4gw1llnp7q1ll-swift-wrapper-5.8/bin/swiftc -j 48 -num-threads 48 -emit-library -o lib/libTSCBasic.so -module-name TSCBasic -module-link-name TSCBasic -emit-module -emit-module-path swift/TSCBasic.swiftmodule -emit-dependencies -DTSCBasic_EXPORTS -O -swift-version 5 -output-file-map Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Release/output-file-map.json -I /build/swift-tools-support-core-ac4871e/build/swift -I /build/swift-tools-support-core-ac4871e/Sources/TSCclibc/include /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Await.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/ByteString.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CStringArray.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CacheableSequence.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Closable.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CodableResult.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CollectionAlgorithms.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CollectionExtensions.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Condition.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/DeltaAlgorithm.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/DiagnosticsEngine.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/DictionaryExtensions.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/DictionaryLiteralExtensions.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/EditDistance.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileInfo.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/GraphAlgorithms.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/HashAlgorithms.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/JSON.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/JSONMapper.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/KeyedPair.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/LazyCache.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Lock.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/OSLog.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/ObjectIdentifierProtocol.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/OrderedDictionary.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/OrderedSet.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/WritableByteStream.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Path.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/PathShims.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Process.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/ProcessEnv.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/ProcessSet.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/RegEx.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Result.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/SortedArray.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/StringConversions.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/SynchronizedQueue.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/TemporaryFile.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/TerminalController.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Thread.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Tuple.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/misc.swift  -Xlinker -soname -Xlinker libTSCBasic.so  -L /nix/store/z3l8jsadaby7k1l6nv2s3wlqsl5mpkav-swift-system/lib/swift_static/linux  -L /build/swift-tools-support-core-ac4871e/build/lib  -L /build/swift-tools-support-core-ac4871e/build/lib  -L /nix/store/1ic9r3d7nav0w08y5pmz5ragn0w8bzjs-swift-corelibs-foundation-5.8/lib/swift/linux   -L /nix/store/apr9hkdvash0hnhy49g4gw1llnp7q1ll-swift-wrapper-5.8/lib   -L /nix/store/2gnjx124klaci9dailw8shcssg6pzjzg-sqlite-3.43.2/lib   -L /nix/store/mm68py2742bv1aklhknd62ylarx0p77l-swift-corelibs-libdispatch-5.8/lib   -L /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0   -L /nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib/lib   -L /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/lib   -L /nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc/lib   -L /nix/store/znlmvpcm58szazkx9knnwrzijwhpxws6-clang-15.0.7-lib/lib   -L /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0   -L /nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/lib64   -L /nix/store/apr9hkdvash0hnhy49g4gw1llnp7q1ll-swift-wrapper-5.8/lib/swift/linux   -L /nix/store/apr9hkdvash0hnhy49g4gw1llnp7q1ll-swift-wrapper-5.8/lib/swift   -L /nix/store/z3l8jsadaby7k1l6nv2s3wlqsl5mpkav-swift-system/lib/swift_static/linux   -L /nix/store/mm68py2742bv1aklhknd62ylarx0p77l-swift-corelibs-libdispatch-5.8/lib/swift   -L /nix/store/1ic9r3d7nav0w08y5pmz5ragn0w8bzjs-swift-corelibs-foundation-5.8/lib/swift/linux   -L /nix/store/1ic9r3d7nav0w08y5pmz5ragn0w8bzjs-swift-corelibs-foundation-5.8/lib/swift -Xlinker -rpath -Xlinker /build/swift-tools-support-core-ac4871e/build/lib:/nix/store/1ic9r3d7nav0w08y5pmz5ragn0w8bzjs-swift-corelibs-foundation-5.8/lib/swift/linux:  /nix/store/z3l8jsadaby7k1l6nv2s3wlqsl5mpkav-swift-system/lib/swift_static/linux/libSystemPackage.a  lib/libTSCLibc.so  lib/libTSCclibc.a  /nix/store/1ic9r3d7nav0w08y5pmz5ragn0w8bzjs-swift-corelibs-foundation-5.8/lib/swift/linux/libFoundation.so  -lgcc  -lgcc_s  -lc  -lgcc  -lgcc_s && :
/build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:358:21: warning: 'init(_:)' is deprecated: use throwing variant instead
        return try? AbsolutePath(String(cString: fsr))
                    ^
/build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:358:21: warning: no calls to throwing functions occur within 'try' expression
        return try? AbsolutePath(String(cString: fsr))
                    ^
/build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:428:24: error: value of optional type 'UnsafeMutablePointer<FILE>?' (aka 'Optional<UnsafeMutablePointer<_IO_FILE>>') must be unwrapped to a value of type 'UnsafeMutablePointer<FILE>' (aka 'UnsafeMutablePointer<_IO_FILE>')
        defer { fclose(fp) }
                       ^
/build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:428:24: note: coalesce using '??' to provide a default when the optional value contains 'nil'
        defer { fclose(fp) }
                       ^
                          ?? <#default value#>
/build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:428:24: note: force-unwrap using '!' to abort execution if the optional value contains 'nil'
        defer { fclose(fp) }
                       ^
                         !
/build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:458:24: error: value of optional type 'UnsafeMutablePointer<FILE>?' (aka 'Optional<UnsafeMutablePointer<_IO_FILE>>') must be unwrapped to a value of type 'UnsafeMutablePointer<FILE>' (aka 'UnsafeMutablePointer<_IO_FILE>')
        defer { fclose(fp) }
                       ^
/build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:458:24: note: coalesce using '??' to provide a default when the optional value contains 'nil'
        defer { fclose(fp) }
                       ^
                          ?? <#default value#>
/build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:458:24: note: force-unwrap using '!' to abort execution if the optional value contains 'nil'
        defer { fclose(fp) }
                       ^
                         !
ninja: build stopped: subcommand failed.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

cc @dtzWill @trepetti @dduan @Trundle @stephank

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-56-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/vf6skxhiqknlnqcxh8n4z2jldzzpb171-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273994
