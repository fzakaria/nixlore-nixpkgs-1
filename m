From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cerberus: 1.3.5 -> 1.3.6
Date: Mon, 30 Dec 2024 09:21:01 +0000
Message-ID: <369027.c2565226837@nixpkgs.nixlore.dev>
In-Reply-To: <369027@nixpkgs.nixlore.dev>
References: <369027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369027#issuecomment-2565226837
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369027`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python313Packages.riscof
- python313Packages.riscof.dist

  :white_check_mark: 53 packages built:

- ansible (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible.dist (ansible_2_17.dist ,python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- napalm
- napalm.dist
- peering-manager
- pyditz
- pyditz.dist
- python312Packages.ansible
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.cerberus
- python312Packages.cerberus.dist
- python312Packages.deal
- python312Packages.deal.dist
- python312Packages.eve
- python312Packages.eve.dist
- python312Packages.icontract
- python312Packages.icontract.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.pylddwrap
- python312Packages.pylddwrap.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.riscof
- python312Packages.riscof.dist
- python312Packages.riscv-config
- python312Packages.riscv-config.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python312Packages.vaa
- python312Packages.vaa.dist
- python313Packages.cerberus
- python313Packages.cerberus.dist
- python313Packages.deal
- python313Packages.deal.dist
- python313Packages.eve
- python313Packages.eve.dist
- python313Packages.icontract
- python313Packages.icontract.dist
- python313Packages.pylddwrap
- python313Packages.pylddwrap.dist
- python313Packages.riscv-config
- python313Packages.riscv-config.dist
- python313Packages.vaa
- python313Packages.vaa.dist
