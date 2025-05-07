From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.elementpath: 4.8.0 -> 5.0.3
Date: Wed, 07 May 2025 19:59:21 +0000
Message-ID: <405009.c2860115662@nixpkgs.nixlore.dev>
In-Reply-To: <405009@nixpkgs.nixlore.dev>
References: <405009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405009#issuecomment-2860115662
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405009`

---
### `aarch64-darwin`

  :fast_forward: 12 packages marked as broken and skipped:

- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.ifcopenshell
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.ifcopenshell
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist

  :x: 86 packages failed to build:

- ansible (ansible_2_18 ,python312Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible-navigator
- ansible-navigator.dist
- ansible.dist (ansible_2_18.dist ,python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- banking
- cve-bin-tool
- cve-bin-tool.dist
- cynthion
- cynthion.dist
- glasgow
- glasgow.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- napalm
- napalm.dist
- pretix-banktool
- pretix-banktool.dist
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.djangosaml2
- python312Packages.djangosaml2.dist
- python312Packages.fints
- python312Packages.fints.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.pysaml2
- python312Packages.pysaml2.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- python312Packages.reqif
- python312Packages.reqif.dist
- python312Packages.sepaxml
- python312Packages.sepaxml.dist
- ttp (python312Packages.ttp)
- ttp.dist (python312Packages.ttp.dist)
- python312Packages.xmlschema
- python312Packages.xmlschema.dist
- python312Packages.yangson
- python312Packages.yangson.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.djangosaml2
- python313Packages.djangosaml2.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.pysaml2
- python313Packages.pysaml2.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- python313Packages.yangson
- python313Packages.yangson.dist
- sby

  :white_check_mark: 6 packages built:

- changedetection-io
- changedetection-io.dist
- python312Packages.elementpath
- python312Packages.elementpath.dist
- python313Packages.elementpath
- python313Packages.elementpath.dist
