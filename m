From: "juxuanu" <juxuanu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swiftpm
Date: Thu, 28 Mar 2024 08:57:06 +0000
Message-ID: <273020.c2024702258@nixpkgs.nixlore.dev>
In-Reply-To: <273020@nixpkgs.nixlore.dev>
References: <273020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273020#issuecomment-2024702258
X-GitHub-Login: juxuanu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't install Swift in my NixOS neither:
```
building Nix...
building the system configuration...
these 24 derivations will be built:
  /nix/store/90y05y6labh7qarimnpkhpy51zmxnmvq-swift-tools-support-core.drv
  /nix/store/bvr7cck7r54j0il2rx2m9vb7nkfdrxr4-fix-stdlib-path.patch.drv
  /nix/store/wq7wvz2am1fcp09678bk7ch9j120dvyj-swift-driver.drv
  /nix/store/1vm6qs51gnm3k6j1wsma1zqjw8m24ybf-swiftpm-bootstrap-5.8.drv
  /nix/store/xqammygp5pp17qbr2qgs55iz7l6xh7ib-prevent-sdk-dirs-warnings.patch.drv
  /nix/store/lwkxswn6v3fjivldssbqsrqizqnhd81b-swiftpm-5.8.drv
  /nix/store/q0xk7arwbb1cml757000751ghxirfhaw-swift-driver-5.8.drv
  /nix/store/jc24lhjlrvj7czxrrss11yhmsz6j8cvg-swift-wrapper-5.8.drv
  /nix/store/0dfljjkfyp06pq3p951m937hk1nbliqk-system-path.drv
  /nix/store/iv5k9y6zdf6j3zz9fzmss5izq8c66l68-dbus-1.drv
  /nix/store/37zcv95pz1nhc8b6khkmhzy551f8avvw-X-Restart-Triggers-dbus-broker.drv
  /nix/store/3jv1i869rgp08vqzjsr5afaza9anzml7-set-environment.drv
  /nix/store/ymcvgvsfrv2ksi33qb69phcisyx5501l-unit-dbus-broker.service.drv
  /nix/store/3slgfx5arsfy82xa4kv35i8y9vjk082n-user-units.drv
  /nix/store/5jgkgvpdq30zpbjsw1hdbk9xdyk9anky-etc-profile.drv
  /nix/store/79v8zdkrw82wvvfif60bwjmn3lwpk34s-etc-zshenv.drv
  /nix/store/d3vngiigr6qgw7dg17428d35cbmvvxkb-X-Restart-Triggers-polkit.drv
  /nix/store/c9diaxdgxnss5z5zmi1lp2skwnsmnaa1-unit-polkit.service.drv
  /nix/store/d0c9jcd5wcjcpc848mfrx3z6cpjy7zyw-unit-dbus-broker.service.drv
  /nix/store/sv4zm3y94b2r2q6wp5sznym91y451zlr-unit-accounts-daemon.service.drv
  /nix/store/d7dc64fj5acfa1wa6my7lmnrgii30dl9-system-units.drv
  /nix/store/fnwzha9millb99x35cbxj5p9n2sm39jd-etc-pam-environment.drv
  /nix/store/mjcj8w91h53sd89sw7shc6wsyrz33msx-etc.drv
  /nix/store/wi6bfsyx45sggnmv1hj64ah7xr26y45g-nixos-system-icar-nixos-23.11.5648.44733514b72e.drv
these 36 paths will be fetched (363.90 MiB download, 2278.33 MiB unpacked):
  /nix/store/a5a6xcw8vqjzs7ynba298cb0bf536pjx-Package.resolved
  /nix/store/i6f93g1bw6fl41024wbf5xymph82bnqd-Package.resolved
  /nix/store/l0fd3zm87335m5kmw7pprl853x0v67nj-Yams
  /nix/store/dzazm7jjc7dc79fm1a506yx7b7xw1zl9-Yams-01835dc
  /nix/store/k03jp2gzl8vhllf3kqmmbr59qfsdfz9q-Yams-f47ba48
  /nix/store/x5q9zk2p3qmvwmk7s54g7cych9qxq870-clang-15.0.7
  /nix/store/nmbarpayvh0y9lch45zbwzl4y3gnq27w-clang-15.0.7-lib
  /nix/store/jv9qj49wawsyyiivvbfivvlq148qbdrb-clang-wrapper-15.0.7
  /nix/store/gllcqp84b35kb9g0av0dsdxgbl262f61-compiler-rt-libc-15.0.7
  /nix/store/lksvgsyv577yq920fphmwy84j982rp2z-compiler-rt-libc-15.0.7-dev
  /nix/store/ll5kli0fi083y8lx3ka2h7xfqj8bhxnl-d3ef9cdf4871a58eddec7ff0e28fe611130da3f9.patch
  /nix/store/s2if007f4hr98jx0hml5pcijjwdsa6y6-llbuild
  /nix/store/g6bls0yzr6nbap61siy3d8dmbiifdbgm-llvm-15.0.7-lib
  /nix/store/5q1rrq1091g5mm6iijnqzvdcx7z9dnh5-stdenv-linux
  /nix/store/nkxgg4qix8mjxafzlbmn7sxal12ssgy6-swift-5.8
  /nix/store/86bvf5yi94djzmnwx0fwxpiycxkrw49c-swift-5.8-lib
  /nix/store/zp0xc2kpg11r9911049y71xjsvsgy4k2-swift-5.8-man
  /nix/store/i2b8893cj3fbmy0hp2nwznm92plsa3cd-swift-argument-parser
  /nix/store/cbphc9fjf9fycy4c6skdfvf8frfn9mll-swift-argument-parser-e394bf3
  /nix/store/v04ni8jvrwhxia2lmcb79li3c6ys9zx9-swift-collections
  /nix/store/140ss4hyk3lcc164n5lr2zhz2dh5awaw-swift-collections-937e904
  /nix/store/kpg1wfajb32rfhwdx31pp6hk9i8jfxhg-swift-corelibs-foundation-5.8
  /nix/store/7kdz3p3470assdaznaijznz4bj20s3pk-swift-corelibs-foundation-5.8-dev
  /nix/store/w73x8kw3p17jswwy6nrd843ra62far7s-swift-corelibs-libdispatch-5.8
  /nix/store/52pzxhhm53y44iabd0w0wyfm0hs5yysl-swift-corelibs-libdispatch-5.8-dev
  /nix/store/kwdbdd4ky3b42r51j4jidbja53qvh3sb-swift-corelibs-xctest-5.8
  /nix/store/rsxhcpn5g6b4z968ydza8w4776cmmqfz-swift-crypto
  /nix/store/c4zs33cpivbkyyyys91xz78p8f8s9jja-swift-crypto-75ec60b
  /nix/store/p5iv7l68cs745mn6g3byd1x3hzh5gmss-swift-driver-5.8-src
  /nix/store/k6fjidxfq1lz32lncy9by0455vpn5sh3-swift-driver-7cfe0c0
  /nix/store/89dz8g2izv4xwlb7qazap9nrawfnmrm6-swift-llbuild-dccfc2e
  /nix/store/mj6v2nd1vxwl3ng32abxwbgvm4x5cwzz-swift-package-manager-5.8-src
  /nix/store/acyp7bzjpkxqnjysys3zy0rmcmi9mqh6-swift-system
  /nix/store/5k21qs254q5ic8sa07ds47cy5naiffxw-swift-system-836bc45
  /nix/store/1iniilvzay99l032ydbxzjd9mdd43a5m-swift-tools-support-core-ac4871e
  /nix/store/7i7iz7fgn36rc44sz8ii1ijysjdzkdyl-swift-wrapper-5.8
copying path '/nix/store/zp0xc2kpg11r9911049y71xjsvsgy4k2-swift-5.8-man' from 'https://cache.nixos.org'...
copying path '/nix/store/gllcqp84b35kb9g0av0dsdxgbl262f61-compiler-rt-libc-15.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/i6f93g1bw6fl41024wbf5xymph82bnqd-Package.resolved' from 'https://cache.nixos.org'...
copying path '/nix/store/dzazm7jjc7dc79fm1a506yx7b7xw1zl9-Yams-01835dc' from 'https://cache.nixos.org'...
copying path '/nix/store/ll5kli0fi083y8lx3ka2h7xfqj8bhxnl-d3ef9cdf4871a58eddec7ff0e28fe611130da3f9.patch' from 'https://cache.nixos.org'...
copying path '/nix/store/cbphc9fjf9fycy4c6skdfvf8frfn9mll-swift-argument-parser-e394bf3' from 'https://cache.nixos.org'...
copying path '/nix/store/p5iv7l68cs745mn6g3byd1x3hzh5gmss-swift-driver-5.8-src' from 'https://cache.nixos.org'...
copying path '/nix/store/89dz8g2izv4xwlb7qazap9nrawfnmrm6-swift-llbuild-dccfc2e' from 'https://cache.nixos.org'...
copying path '/nix/store/5k21qs254q5ic8sa07ds47cy5naiffxw-swift-system-836bc45' from 'https://cache.nixos.org'...
copying path '/nix/store/1iniilvzay99l032ydbxzjd9mdd43a5m-swift-tools-support-core-ac4871e' from 'https://cache.nixos.org'...
copying path '/nix/store/g6bls0yzr6nbap61siy3d8dmbiifdbgm-llvm-15.0.7-lib' from 'https://cache.nixos.org'...
building '/nix/store/xqammygp5pp17qbr2qgs55iz7l6xh7ib-prevent-sdk-dirs-warnings.patch.drv'...
copying path '/nix/store/a5a6xcw8vqjzs7ynba298cb0bf536pjx-Package.resolved' from 'https://cache.nixos.org'...
copying path '/nix/store/k03jp2gzl8vhllf3kqmmbr59qfsdfz9q-Yams-f47ba48' from 'https://cache.nixos.org'...
copying path '/nix/store/140ss4hyk3lcc164n5lr2zhz2dh5awaw-swift-collections-937e904' from 'https://cache.nixos.org'...
copying path '/nix/store/c4zs33cpivbkyyyys91xz78p8f8s9jja-swift-crypto-75ec60b' from 'https://cache.nixos.org'...
copying path '/nix/store/k6fjidxfq1lz32lncy9by0455vpn5sh3-swift-driver-7cfe0c0' from 'https://cache.nixos.org'...
copying path '/nix/store/v04ni8jvrwhxia2lmcb79li3c6ys9zx9-swift-collections' from 'https://cache.nixos.org'...
copying path '/nix/store/mj6v2nd1vxwl3ng32abxwbgvm4x5cwzz-swift-package-manager-5.8-src' from 'https://cache.nixos.org'...
copying path '/nix/store/acyp7bzjpkxqnjysys3zy0rmcmi9mqh6-swift-system' from 'https://cache.nixos.org'...
copying path '/nix/store/lksvgsyv577yq920fphmwy84j982rp2z-compiler-rt-libc-15.0.7-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/nmbarpayvh0y9lch45zbwzl4y3gnq27w-clang-15.0.7-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/x5q9zk2p3qmvwmk7s54g7cych9qxq870-clang-15.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/86bvf5yi94djzmnwx0fwxpiycxkrw49c-swift-5.8-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/jv9qj49wawsyyiivvbfivvlq148qbdrb-clang-wrapper-15.0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/5q1rrq1091g5mm6iijnqzvdcx7z9dnh5-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/nkxgg4qix8mjxafzlbmn7sxal12ssgy6-swift-5.8' from 'https://cache.nixos.org'...
copying path '/nix/store/w73x8kw3p17jswwy6nrd843ra62far7s-swift-corelibs-libdispatch-5.8' from 'https://cache.nixos.org'...
copying path '/nix/store/kpg1wfajb32rfhwdx31pp6hk9i8jfxhg-swift-corelibs-foundation-5.8' from 'https://cache.nixos.org'...
copying path '/nix/store/52pzxhhm53y44iabd0w0wyfm0hs5yysl-swift-corelibs-libdispatch-5.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l0fd3zm87335m5kmw7pprl853x0v67nj-Yams' from 'https://cache.nixos.org'...
copying path '/nix/store/s2if007f4hr98jx0hml5pcijjwdsa6y6-llbuild' from 'https://cache.nixos.org'...
copying path '/nix/store/i2b8893cj3fbmy0hp2nwznm92plsa3cd-swift-argument-parser' from 'https://cache.nixos.org'...
copying path '/nix/store/7kdz3p3470assdaznaijznz4bj20s3pk-swift-corelibs-foundation-5.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/kwdbdd4ky3b42r51j4jidbja53qvh3sb-swift-corelibs-xctest-5.8' from 'https://cache.nixos.org'...
copying path '/nix/store/rsxhcpn5g6b4z968ydza8w4776cmmqfz-swift-crypto' from 'https://cache.nixos.org'...
copying path '/nix/store/7i7iz7fgn36rc44sz8ii1ijysjdzkdyl-swift-wrapper-5.8' from 'https://cache.nixos.org'...
building '/nix/store/bvr7cck7r54j0il2rx2m9vb7nkfdrxr4-fix-stdlib-path.patch.drv'...
building '/nix/store/90y05y6labh7qarimnpkhpy51zmxnmvq-swift-tools-support-core.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/1iniilvzay99l032ydbxzjd9mdd43a5m-swift-tools-support-core-ac4871e
source root is swift-tools-support-core-ac4871e
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/share/doc/SwiftTSC -DCMAKE_INSTALL_INFODIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/include -DCMAKE_INSTALL_SBINDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/jv9qj49wawsyyiivvbfivvlq148qbdrb-clang-wrapper-15.0.7/bin/strip -DCMAKE_RANLIB=/nix/store/jv9qj49wawsyyiivvbfivvlq148qbdrb-clang-wrapper-15.0.7/bin/ranlib -DCMAKE_AR=/nix/store/jv9qj49wawsyyiivvbfivvlq148qbdrb-clang-wrapper-15.0.7/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/792k22hcwl026j6kgd9c12gqkyhkxgv9-swift-tools-support-core -DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON 
-- The C compiler identification is Clang 15.0.7
-- The Swift compiler identification is Apple 5.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/jv9qj49wawsyyiivvbfivvlq148qbdrb-clang-wrapper-15.0.7/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Check for working Swift compiler: /nix/store/7i7iz7fgn36rc44sz8ii1ijysjdzkdyl-swift-wrapper-5.8/bin/swiftc
-- Check for working Swift compiler: /nix/store/7i7iz7fgn36rc44sz8ii1ijysjdzkdyl-swift-wrapper-5.8/bin/swiftc - works
-- Configuring done (0.5s)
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
build flags: -j16
[1/6] Building C object Sources/TSCclibc/CMakeFiles/TSCclibc.dir/libc.c.o
[2/6] Building C object Sources/TSCclibc/CMakeFiles/TSCclibc.dir/process.c.o
[3/6] Linking C static library lib/libTSCclibc.a
[4/6] Linking Swift shared library lib/libTSCLibc.so
[5/6] Linking Swift shared library lib/libTSCBasic.so
FAILED: lib/libTSCBasic.so Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Await.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/ByteString.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CStringArray.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CacheableSequence.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Closable.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CodableResult.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CollectionAlgorithms.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/CollectionExtensions.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Condition.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/DeltaAlgorithm.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/DiagnosticsEngine.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/DictionaryExtensions.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/DictionaryLiteralExtensions.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/EditDistance.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/FileInfo.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/FileSystem.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/GraphAlgorithms.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/HashAlgorithms.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/JSON.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/JSONMapper.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/KeyedPair.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/LazyCache.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Lock.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/OSLog.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/ObjectIdentifierProtocol.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/OrderedDictionary.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/OrderedSet.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/WritableByteStream.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Path.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/PathShims.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Process.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/ProcessEnv.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/ProcessSet.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/RegEx.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Result.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/SortedArray.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/StringConversions.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/SynchronizedQueue.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/TemporaryFile.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/TerminalController.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Thread.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Tuple.swift.o Sources/TSCBasic/CMakeFiles/TSCBasic.dir/misc.swift.o swift/TSCBasic.swiftmodule 
: && /nix/store/7i7iz7fgn36rc44sz8ii1ijysjdzkdyl-swift-wrapper-5.8/bin/swiftc -j 16 -num-threads 16 -emit-library -o lib/libTSCBasic.so -module-name TSCBasic -module-link-name TSCBasic -emit-module -emit-module-path swift/TSCBasic.swiftmodule -emit-dependencies -DTSCBasic_EXPORTS -O -swift-version 5 -output-file-map Sources/TSCBasic/CMakeFiles/TSCBasic.dir/Release/output-file-map.json -I /build/swift-tools-support-core-ac4871e/build/swift -I /build/swift-tools-support-core-ac4871e/Sources/TSCclibc/include /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Await.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/ByteString.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CStringArray.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CacheableSequence.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Closable.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CodableResult.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CollectionAlgorithms.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/CollectionExtensions.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Condition.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/DeltaAlgorithm.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/DiagnosticsEngine.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/DictionaryExtensions.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/DictionaryLiteralExtensions.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/EditDistance.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileInfo.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/GraphAlgorithms.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/HashAlgorithms.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/JSON.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/JSONMapper.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/KeyedPair.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/LazyCache.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Lock.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/OSLog.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/ObjectIdentifierProtocol.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/OrderedDictionary.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/OrderedSet.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/WritableByteStream.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Path.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/PathShims.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Process.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/ProcessEnv.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/ProcessSet.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/RegEx.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Result.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/SortedArray.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/StringConversions.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/SynchronizedQueue.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/TemporaryFile.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/TerminalController.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Thread.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/Tuple.swift /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/misc.swift  -Xlinker -soname -Xlinker libTSCBasic.so  -L /nix/store/acyp7bzjpkxqnjysys3zy0rmcmi9mqh6-swift-system/lib/swift_static/linux  -L /build/swift-tools-support-core-ac4871e/build/lib  -L /build/swift-tools-support-core-ac4871e/build/lib  -L /nix/store/kpg1wfajb32rfhwdx31pp6hk9i8jfxhg-swift-corelibs-foundation-5.8/lib/swift/linux   -L /nix/store/7i7iz7fgn36rc44sz8ii1ijysjdzkdyl-swift-wrapper-5.8/lib   -L /nix/store/r6a0kxys5v75c7ha6cnm9zizr5255xjx-sqlite-3.43.2/lib   -L /nix/store/w73x8kw3p17jswwy6nrd843ra62far7s-swift-corelibs-libdispatch-5.8/lib   -L /nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib/gcc/x86_64-unknown-linux-gnu/12.3.0   -L /nix/store/a3zlvnswi1p8cg7i9w4lpnvaankc7dxx-gcc-12.3.0-lib/lib   -L /nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib   -L /nix/store/l0ydz31lwa97zickpsxj2vmprcigh1m4-gcc-12.3.0-libgcc/lib   -L /nix/store/nmbarpayvh0y9lch45zbwzl4y3gnq27w-clang-15.0.7-lib/lib   -L /nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib64/gcc/x86_64-unknown-linux-gnu/12.3.0   -L /nix/store/fdiknsmnnczx6brsbppyljcs9hqckawk-gcc-12.3.0/lib64   -L /nix/store/7i7iz7fgn36rc44sz8ii1ijysjdzkdyl-swift-wrapper-5.8/lib/swift/linux   -L /nix/store/7i7iz7fgn36rc44sz8ii1ijysjdzkdyl-swift-wrapper-5.8/lib/swift   -L /nix/store/acyp7bzjpkxqnjysys3zy0rmcmi9mqh6-swift-system/lib/swift_static/linux   -L /nix/store/w73x8kw3p17jswwy6nrd843ra62far7s-swift-corelibs-libdispatch-5.8/lib/swift   -L /nix/store/kpg1wfajb32rfhwdx31pp6hk9i8jfxhg-swift-corelibs-foundation-5.8/lib/swift/linux   -L /nix/store/kpg1wfajb32rfhwdx31pp6hk9i8jfxhg-swift-corelibs-foundation-5.8/lib/swift -Xlinker -rpath -Xlinker /build/swift-tools-support-core-ac4871e/build/lib:/nix/store/kpg1wfajb32rfhwdx31pp6hk9i8jfxhg-swift-corelibs-foundation-5.8/lib/swift/linux:  /nix/store/acyp7bzjpkxqnjysys3zy0rmcmi9mqh6-swift-system/lib/swift_static/linux/libSystemPackage.a  lib/libTSCLibc.so  lib/libTSCclibc.a  /nix/store/kpg1wfajb32rfhwdx31pp6hk9i8jfxhg-swift-corelibs-foundation-5.8/lib/swift/linux/libFoundation.so  -lgcc  -lgcc_s  -lc  -lgcc  -lgcc_s && :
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
