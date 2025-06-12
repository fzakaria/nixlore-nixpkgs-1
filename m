From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z3: build with cmake, 4.15.0 -> 4.15.1
Date: Thu, 12 Jun 2025 00:02:18 +0000
Message-ID: <415966.c2964579661@nixpkgs.nixlore.dev>
In-Reply-To: <415966@nixpkgs.nixlore.dev>
References: <415966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415966#issuecomment-2964579661
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415966`
Commit: `4ddffb35aabf8c022e64f280578343942cf10996`

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- haskellPackages.copilot-verifier
- python313Packages.claripy
- python313Packages.claripy.dist
- python313Packages.deal
- python313Packages.deal-solver
- python313Packages.deal-solver.dist
- python313Packages.deal.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist

  :white_check_mark: 97 packages built:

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
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- sail-riscv
- sby
- simbaplusplus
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
configureFlags: --verbose --prefix=/nix/store/ym4dcmnydgf99blgalkrkph5igr6k1js-copilot-verifier-4.3 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=gcc --package-db=/build/tmp.FKIjjIVqEG/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/dghn4dvkpxjjdcf24q79wyg0ls8mwqbb-ncurses-6.5/lib --extra-lib-dirs=/nix/store/ikic5fn58wk2crxywcs9qabbri77ilpw-libffi-3.4.8/lib --extra-lib-dirs=/nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib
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

python313Packages.claripy
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/l978bchdrd45cypnp8kr00qmi3r579lq-python3.13-claripy-9.2.154/lib/python3.13/site-packages/claripy/__init__.py", line 3, in <module>
    from claripy import algorithm, annotation, ast, backends
  File "/nix/store/l978bchdrd45cypnp8kr00qmi3r579lq-python3.13-claripy-9.2.154/lib/python3.13/site-packages/claripy/backends/__init__.py", line 7, in <module>
    from .backend_z3 import BackendZ3
  File "/nix/store/l978bchdrd45cypnp8kr00qmi3r579lq-python3.13-claripy-9.2.154/lib/python3.13/site-packages/claripy/backends/backend_z3.py", line 16, in <module>
    import z3
ModuleNotFoundError: No module named 'z3'</pre>

python313Packages.deal-solver
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/cg5j38zfqz25a5zd4l8qh3bgziv3vxzm-python3.13-deal-solver-0.1.2/lib/python3.13/site-packages/deal_solver/__init__.py", line 7, in <module>
    from ._eval_contracts import Contract
  File "/nix/store/cg5j38zfqz25a5zd4l8qh3bgziv3vxzm-python3.13-deal-solver-0.1.2/lib/python3.13/site-packages/deal_solver/_eval_contracts.py", line 7, in <module>
    from ._context import Context, Scope
  File "/nix/store/cg5j38zfqz25a5zd4l8qh3bgziv3vxzm-python3.13-deal-solver-0.1.2/lib/python3.13/site-packages/deal_solver/_context/__init__.py", line 3, in <module>
    from ._context import Context
  File "/nix/store/cg5j38zfqz25a5zd4l8qh3bgziv3vxzm-python3.13-deal-solver-0.1.2/lib/python3.13/site-packages/deal_solver/_context/_context.py", line 5, in <module>
    import z3
ModuleNotFoundError: No module named 'z3'</pre>

python313Packages.model-checker
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/yy0xvc2rydhrs0h1v8d7r3sql347xzz5-python3-3.13.3/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/zqj4q2sh3lhfw2yq0hwmg4clfajj0zs2-python3.13-model-checker-0.9.21/lib/python3.13/site-packages/model_checker/__init__.py", line 26, in <module>
    from .utils import get_model_checker_version
  File "/nix/store/zqj4q2sh3lhfw2yq0hwmg4clfajj0zs2-python3.13-model-checker-0.9.21/lib/python3.13/site-packages/model_checker/utils.py", line 24, in <module>
    from z3 import(
    ...<4 lines>...
    )
ModuleNotFoundError: No module named 'z3'</pre>
