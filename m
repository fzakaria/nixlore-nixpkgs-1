From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z3: build with cmake, 4.15.0 -> 4.15.1
Date: Thu, 12 Jun 2025 12:49:41 +0000
Message-ID: <415966.c2966588669@nixpkgs.nixlore.dev>
In-Reply-To: <415966@nixpkgs.nixlore.dev>
References: <415966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415966#issuecomment-2966588669
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415966`
Commit: `7bcc01e2df6910f2dcf71d6e6bae01d6b4f92554`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- haskellPackages.copilot-verifier
- simbaplusplus

  :white_check_mark: 109 packages built:

- acl2
- alive2
- boogie (dotnetPackages.Boogie)
- circt
- circt.dev
- circt.lib
- cynthion (python312Packages.cynthion)
- cynthion.dist (python312Packages.cynthion.dist)
- dafny
- foundry
- fstar
- ghidra-extensions.kaiju
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.copilot
- haskellPackages.copilot-language
- haskellPackages.copilot-language.doc
- haskellPackages.copilot-libraries
- haskellPackages.copilot-libraries.doc
- haskellPackages.copilot-theorem
- haskellPackages.copilot-theorem.doc
- haskellPackages.copilot.doc
- haskellPackages.crucible-llvm
- haskellPackages.crucible-llvm.doc
- haskellPackages.crux-llvm
- haskellPackages.crux-llvm.data
- haskellPackages.crux-llvm.doc
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.rest-rewrite
- haskellPackages.z3
- haskellPackages.z3.doc
- iprover
- isabelle
- isabelle-components.isabelle-linter
- key
- libbap
- pony-corral
- ponyc
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.claripy
- python312Packages.claripy.dist
- python312Packages.deal
- python312Packages.deal-solver
- python312Packages.deal-solver.dist
- python312Packages.deal.dist
- python312Packages.icontract
- python312Packages.icontract.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.model-checker
- python312Packages.model-checker.dist
- python312Packages.pylddwrap
- python312Packages.pylddwrap.dist
- z3.python (python312Packages.z3-solver)
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.bap
- python313Packages.bap.dist
- python313Packages.claripy
- python313Packages.claripy.dist
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.z3-solver (python313Packages.z3-solver.dev, python313Packages.z3-solver.lib, python313Packages.z3-solver.python)
- sail-riscv
- sby
- solc
- symcc
- tlaps
- ugarit
- vampire
- z3
- z3-tptp
- z3.dev
- z3.lib

---

Error logs: `aarch64-linux`

haskellPackages.copilot-verifier
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configureFlags: --verbose --prefix=/nix/store/qsjhm2p4fvvspcf2lkakvs4xn0x339ba-copilot-verifier-4.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.By0EgzroBf/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/dghn4dvkpxjjdcf24q79wyg0ls8mwqbb-ncurses-6.5/lib --extra-lib-dirs=/nix/store/ikic5fn58wk2crxywcs9qabbri77ilpw-libffi-3.4.8/lib --extra-lib-dirs=/nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib
Using Parsec parser
Configuring copilot-verifier-4.3...
CallStack (from HasCallStack):
  withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:368:14 in Cabal-3.10.3.0-7c7a:Distribution.Simple.Utils
Error: Setup: Encountered missing or private dependencies:
copilot >=4.3 && <4.4,
copilot-c99 >=4.3 && <4.4,
copilot-core >=4.3 && <4.4,
copilot-language >=4.3 && <4.4,
copilot-libraries >=4.3 && <4.4,
copilot-prettyprinter >=4.3 && <4.4,
copilot-theorem >=4.3 && <4.4,
crux-llvm >=0.9 && <0.10,
llvm-pretty >=0.12.1.0 && <0.13
</pre>

simbaplusplus
<pre>RelWithDebInfo/PYTHON_EXECUTABLE-NOTFOUND
RelWithDebInfo/PYTHON_EXECUTABLE-NOTFOUND
Deployment/PYTHON_EXECUTABLE-NOTFOUND
Deployment/PYTHON_EXECUTABLE-NOTFOUND
Development/PYTHON_EXECUTABLE-NOTFOUND
Development/PYTHON_EXECUTABLE-NOTFOUND
Unable to find executable: PYTHON_EXECUTABLE-NOTFOUND
4/4 Test #4: MBAs_Linear_64bit_unsigned_llvm .......................***Not Run   0.00 sec

0% tests passed, 4 tests failed out of 4

Total Test time (real) =   0.01 sec

The following tests FAILED:
	  1 - Convert_DATA_to_LLVM (Not Run)
	  2 - MBAs_Linear_64bit_unsigned_llvm_detect_and_simplify (Not Run)
	  3 - MBAs_Linear_64bit_unsigned (Not Run)
	  4 - MBAs_Linear_64bit_unsigned_llvm (Not Run)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
