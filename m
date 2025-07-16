From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] agda: fixes for 2.8.0
Date: Wed, 16 Jul 2025 18:15:34 +0000
Message-ID: <424180.c3079748642@nixpkgs.nixlore.dev>
In-Reply-To: <424180@nixpkgs.nixlore.dev>
References: <424180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424180#issuecomment-3079748642
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424180`
Commit: `1288f57e557951419770b5691fc613f8e3266c73`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- haskellPackages.agda2hs
- haskellPackages.agda2hs.data
- haskellPackages.agda2hs.doc

  :white_check_mark: 14 packages built:

- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- haskellPackages.Agda
- haskellPackages.Agda.bin
- haskellPackages.Agda.data
- haskellPackages.Agda.doc
- nixpkgs-manual

---

Error logs: `x86_64-linux`

haskellPackages.agda2hs
<pre>setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file "agda2hs-1.3/src/Main.hs"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: compileBuildDriverPhase
@nix { "action": "setPhase", "phase": "compileBuildDriverPhase" }
setupCompileFlags: -package-db=/build/tmp.wC6BMP047K/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.wC6BMP047K/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/l5l96qqn3axm9iq48fwl1nzp81wynvbb-agda2hs-1.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --datadir=/nix/store/w6h2fqag9rrbm753vj2p6vkkn04cji2j-agda2hs-1.3-data/share/ghc-9.8.4 --docdir=/nix/store/xl12awbdnr45hb7b7d4i5n3imfi3wmdz-agda2hs-1.3-doc/share/doc/agda2hs-1.3 --with-gcc=gcc --package-db=/build/tmp.wC6BMP047K/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/sbjkm6a7p6f97xqgy4i83rdi1q71nxcz-ncurses-6.5/lib --extra-lib-dirs=/nix/store/v4vqyvb5gq799b1v3qf5lyyij7pnjfiz-libffi-3.4.8/lib --extra-lib-dirs=/nix/store/n5fkds5i1pzcbv85x4v89hdlbx2l9kwz-elfutils-0.193/lib --extra-lib-dirs=/nix/store/b3fnpzhiqz05x68kmar2av1n5ma5s316-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/pi0qlx5s0ij1v76jl4dlzjccxcxzw56i-numactl-2.0.18/lib
Using Parsec parser
Configuring agda2hs-1.3...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-73f4:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
Agda >=2.7.0 && <2.8.0
</pre>
