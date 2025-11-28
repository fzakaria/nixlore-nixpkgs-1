From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fints2ledger
Date: Fri, 28 Nov 2025 22:12:16 +0000
Message-ID: <370759.c3590620358@nixpkgs.nixlore.dev>
In-Reply-To: <370759@nixpkgs.nixlore.dev>
References: <370759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370759#issuecomment-3590620358
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!  That's awesome!  I tried to add it to my system, but encounter a build failure:
```
fints2ledger> [2 of 2] Linking Setup
fints2ledger> Running phase: updateAutotoolsGnuConfigScriptsPhase
fints2ledger> Running phase: configurePhase
fints2ledger> configureFlags: --verbose --prefix=/nix/store/gqfmcqbymdqjnrx7dwqym3vchnzbnnq7-fints2ledger-1.3.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --datadir=/nix/store/8jyfm4ib6w6asx1s5q19jbklb2ymn0rx-fints2ledger-1.3.1-data/share/ghc-9.10.3 --with-gcc=gcc --package-db=/build/tmp.q8fF653QVE/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/yijhn548p2589pkybgvbhll09bqsxy0q-ncurses-6.5/lib --extra-lib-dirs=/nix/store/b9p0zpa93hwvh4d0r1rmgc2500yx2ldn-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/1nqqjacc6dnj61jlpgz5hk9zdjbfidbr-elfutils-0.194/lib --extra-lib-dirs=/nix/store/54jkwsavi3fdciqfyjmbilq0jhvv4jga-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/gdni20c8009xdz8gms6yn1r2hfhmk1jk-numactl-2.0.18/lib
fints2ledger> Using Parsec parser
fints2ledger> Warning: fints2ledger.cabal:91:43: version with tags
fints2ledger> Configuring fints2ledger-1.3.1...
fints2ledger> Error: [Cabal-8010]
fints2ledger> Encountered missing or private dependencies:
fints2ledger>     hledger-lib >=1.27.1 && <1.43, sydtest >=0.15 && <=0.20
fints2ledger> CallStack (from HasCallStack):
fints2ledger>   dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-c387:Distribution.Simple.Configure
fints2ledger>
```
Is this an issue in fints2ledger's `flake.nix`, or more likely a problem with how I tried to add it to my own system's `flake.nix`?
