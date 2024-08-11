From: "ovitus" <ovitus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot build cabal-install
Date: Sun, 11 Aug 2024 14:21:06 +0000
Message-ID: <333921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333921
X-GitHub-Login: ovitus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64 system on the latest version of unstable nixpkgs:
```
error: builder for '/nix/store/jw974sp9r7shbmfbl2l9ry6lpgd21d67-semaphore-compat-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: configurePhase
       > calling 'preConfigure' function hook '_multioutConfig'
       > configureFlags: --verbose --prefix=/nix/store/j2q8h8idshjj7xzdk9k4f2r4hc5m8zjg-semaphore-compat-1.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/pabbis3vq2w8bmmkcspdygas0gg2qlw5-semaphore-compat-1.0.0-doc/share/doc/semaphore-compat-1.0.0 --with-gcc=gcc --package-db=/build/tmp.prFqGOmJqi/package.conf.d --ghc-option=-j8 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/2miqwqdkz7x8klqqyd49ld7ci6ymgmbx-ncurses-6.4.20221231/lib --extra-lib-dirs=/nix/store/nrr9qkx1pg9d3bypardwmz4q4n7cz2h4-libffi-3.4.6/lib --extra-lib-dirs=/nix/store/sk61fzp268wmi1f21viahz0kv1siydp9-gmp-with-cxx-6.3.0/lib
       > Using Parsec parser
       > Configuring semaphore-compat-1.0.0...
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
       > Error: Setup: Encountered missing or private dependencies:
       > unix >=2.8.1.0 && <2.9
       >
       For full logs, run 'nix log /nix/store/jw974sp9r7shbmfbl2l9ry6lpgd21d67-semaphore-compat-1.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/wkrpyn040kyiqwhk6i0afmr8rpa6z8pw-ghc-9.4.8-with-packages.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p2xf2s7qr1b4biq0hssci7scripmykdc-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hph94salkvr6g261b97nlafk3yx0wxdd-nixos-system-nixos-24.11.20240809.5e0ca22.drv' failed to build
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333921
