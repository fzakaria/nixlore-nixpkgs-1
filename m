From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Mon, 30 Dec 2024 23:27:59 +0000
Message-ID: <327052.c2566005051@nixpkgs.nixlore.dev>
In-Reply-To: <327052@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#issuecomment-2566005051
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 327052`

---
### `x86_64-linux`

  :fast_forward: 16 packages marked as broken and skipped:

- python312Packages.angr
- python312Packages.angr.dist
- python312Packages.angrcli
- python312Packages.angrcli.dist
- python312Packages.angrop
- python312Packages.angrop.dist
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

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 23 packages failed to build:

- cynthion
- cynthion.dist
- glasgow
- glasgow.dist
- hal-hardware-analyzer
- isabelle
- isabelle-components.isabelle-linter
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- sby
- solc
- tlaps
- ugarit

  :white_check_mark: 69 packages built:

- acl2
- alive2
- circt
- circt.dev
- circt.lib
- fstar
- iprover
- klee
- libbap
- ocamlPackages.z3
- pony-corral
- ponyc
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
- python312Packages.z3-solver (python312Packages.z3-solver.dev ,python312Packages.z3-solver.lib ,python312Packages.z3-solver.python)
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
- sail-riscv-rv32
- sail-riscv-rv64
- symcc
- vampire
- z3
- z3-tptp
- z3.dev
- z3.lib
- z3.python
- z3_4_11
- z3_4_11.dev
- z3_4_11.lib
- z3_4_11.python
- z3_4_12
- z3_4_12.dev
- z3_4_12.lib
- z3_4_12.python
- z3_4_8
- z3_4_8.dev
- z3_4_8.lib
- z3_4_8.python
- z3_4_8_5
- z3_4_8_5.dev
- z3_4_8_5.lib
- z3_4_8_5.python

----

Those newer failures looked like compiler changes. acl2 OOMed again (but recovered on the subsequent build)
