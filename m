From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.11] z3_4_12: 4.12.5 -> 4.12.6; z3_4_13: init at 4.13.4; fix Z3 builds
Date: Sun, 09 Feb 2025 17:01:32 +0000
Message-ID: <374875.c2646407877@nixpkgs.nixlore.dev>
In-Reply-To: <374875@nixpkgs.nixlore.dev>
References: <374875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374875#issuecomment-2646407877
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374875`

---
### `x86_64-linux`

  :fast_forward: 14 packages marked as broken and skipped:

- boogie
- dotnetPackages.Boogie
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist

  :x: 16 packages failed to build:

- python311Packages.deal
- python311Packages.deal-solver
- python311Packages.deal-solver.dist
- python311Packages.deal.dist
- python311Packages.icontract
- python311Packages.icontract.dist
- python311Packages.pylddwrap
- python311Packages.pylddwrap.dist
- python312Packages.deal
- python312Packages.deal-solver
- python312Packages.deal-solver.dist
- python312Packages.deal.dist
- python312Packages.icontract
- python312Packages.icontract.dist
- python312Packages.pylddwrap
- python312Packages.pylddwrap.dist

  :white_check_mark: 82 packages built:

- acl2
- alive2
- circt
- circt.dev
- circt.lib
- dafny
- fstar
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.rest-rewrite
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- iprover
- isabelle
- isabelle-components.isabelle-linter
- klee
- libbap
- pony-corral
- ponyc
- python311Packages.amaranth
- python311Packages.amaranth-boards
- python311Packages.amaranth-boards.dist
- python311Packages.amaranth-soc
- python311Packages.amaranth-soc.dist
- python311Packages.amaranth.dist
- python311Packages.bap
- python311Packages.bap.dist
- python311Packages.claripy
- python311Packages.claripy.dist
- python311Packages.miasm
- python311Packages.miasm.dist
- python311Packages.model-checker
- python311Packages.model-checker.dist
- python311Packages.z3-solver (python311Packages.z3-solver.dev ,python311Packages.z3-solver.lib ,python311Packages.z3-solver.python)
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.claripy
- python312Packages.claripy.dist
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.model-checker
- python312Packages.model-checker.dist
- python312Packages.z3-solver (python312Packages.z3-solver.dev ,python312Packages.z3-solver.lib ,python312Packages.z3-solver.python)
- sail-riscv-rv32
- sail-riscv-rv64
- sby
- solc
- tlaps
- ugarit
- vampire
- z3 (z3_4_8)
- z3-tptp
- z3.dev (z3_4_8.dev)
- z3.lib (z3_4_8.lib)
- z3.python (z3_4_8.python)
- z3_4_11
- z3_4_11.dev
- z3_4_11.lib
- z3_4_11.python
- z3_4_12
- z3_4_12.dev
- z3_4_12.lib
- z3_4_12.python
- z3_4_13
- z3_4_13.dev
- z3_4_13.lib
- z3_4_13.python
- z3_4_8_5
- z3_4_8_5.dev
- z3_4_8_5.lib
- z3_4_8_5.python

---
### `aarch64-darwin`

  :fast_forward: 19 packages marked as broken and skipped:

- boogie
- dotnetPackages.Boogie
- isabelle
- isabelle-components.isabelle-linter
- python311Packages.angr
- python311Packages.angr.dist
- python311Packages.angrcli
- python311Packages.angrcli.dist
- python311Packages.angrop
- python311Packages.angrop.dist
- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
- sail-riscv-rv32
- sail-riscv-rv64
- tlaps

  :x: 6 packages failed to build:

- pony-corral
- ponyc
- python312Packages.deal
- python312Packages.deal.dist
- python312Packages.icontract
- python312Packages.icontract.dist

  :white_check_mark: 80 packages built:

- acl2
- alive2
- circt
- circt.dev
- circt.lib
- dafny
- fstar
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- haskellPackages.hz3
- haskellPackages.hz3.doc
- haskellPackages.rest-rewrite
- haskellPackages.smtlib-backends-z3
- haskellPackages.smtlib-backends-z3.doc
- haskellPackages.z3
- haskellPackages.z3.doc
- libbap
- python311Packages.amaranth
- python311Packages.amaranth-boards
- python311Packages.amaranth-boards.dist
- python311Packages.amaranth-soc
- python311Packages.amaranth-soc.dist
- python311Packages.amaranth.dist
- python311Packages.bap
- python311Packages.bap.dist
- python311Packages.claripy
- python311Packages.claripy.dist
- python311Packages.deal
- python311Packages.deal-solver
- python311Packages.deal-solver.dist
- python311Packages.deal.dist
- python311Packages.icontract
- python311Packages.icontract.dist
- python311Packages.miasm
- python311Packages.miasm.dist
- python311Packages.model-checker
- python311Packages.model-checker.dist
- python311Packages.z3-solver (python311Packages.z3-solver.dev ,python311Packages.z3-solver.lib ,python311Packages.z3-solver.python)
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.bap
- python312Packages.bap.dist
- python312Packages.claripy
- python312Packages.claripy.dist
- python312Packages.deal-solver
- python312Packages.deal-solver.dist
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.model-checker
- python312Packages.model-checker.dist
- python312Packages.z3-solver (python312Packages.z3-solver.dev ,python312Packages.z3-solver.lib ,python312Packages.z3-solver.python)
- sby
- ugarit
- vampire
- z3 (z3_4_8)
- z3-tptp
- z3.dev (z3_4_8.dev)
- z3.lib (z3_4_8.lib)
- z3.python (z3_4_8.python)
- z3_4_11
- z3_4_11.dev
- z3_4_11.lib
- z3_4_11.python
- z3_4_12
- z3_4_12.dev
- z3_4_12.lib
- z3_4_12.python
- z3_4_13
- z3_4_13.dev
- z3_4_13.lib
- z3_4_13.python
- z3_4_8_5
- z3_4_8_5.dev
- z3_4_8_5.lib
- z3_4_8_5.python

---

python312Packges.deal-solver was just flaky, built fine when trying again.

All others are already broken for me on release-24.11

No blockers.
