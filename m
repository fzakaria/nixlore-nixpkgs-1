From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: drop all but 4.14.x
Date: Mon, 21 Apr 2025 08:43:26 +0000
Message-ID: <374929.c2817954966@nixpkgs.nixlore.dev>
In-Reply-To: <374929@nixpkgs.nixlore.dev>
References: <374929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374929#issuecomment-2817954966
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### ⚠️ Warning: this build uses a ton of RAM ⚠️

128 GB was insufficient to run `nixpkgs-review` on a 24 core EPYC 4 with the standard job count and parallelism. Beware!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374929`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist

  :x: 5 packages failed to build:

- glasgow
- glasgow.dist
- pony-corral
- ponyc
- ugarit

  :white_check_mark: 84 packages built:

- acl2
- alive2
- circt
- circt.dev
- circt.lib
- cynthion
- cynthion.dist
- dafny
- foundry
- fstar
- ghidra-extensions.kaiju
- hal-hardware-analyzer
- iprover
- isabelle
- isabelle-components.isabelle-linter
- key
- klee
- libbap
- nb
- nixpkgs-manual
- ocamlPackages.z3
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
- python312Packages.miasm
- python312Packages.miasm.dist
- python312Packages.model-checker
- python312Packages.model-checker.dist
- python312Packages.pylddwrap
- python312Packages.pylddwrap.dist
- z3.python (python312Packages.z3-solver ,z3_4_14.python)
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
- python313Packages.model-checker
- python313Packages.model-checker.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.z3-solver (python313Packages.z3-solver.dev ,python313Packages.z3-solver.lib ,python313Packages.z3-solver.python)
- ruff-lsp
- ruff-lsp.dist
- sail-riscv
- sby
- simbaplusplus
- solc
- symcc
- tlaps
- vampire
- z3 (z3_4_14)
- z3-tptp
- z3.dev (z3_4_14.dev)
- z3.lib (z3_4_14.lib)

----

ponyc is being fixed in #396553. Other failures look unrelated.
