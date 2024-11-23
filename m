From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.elementpath: 4.5.0 -> 4.7.0
Date: Sat, 23 Nov 2024 21:34:13 +0000
Message-ID: <351814.c2495661271@nixpkgs.nixlore.dev>
In-Reply-To: <351814@nixpkgs.nixlore.dev>
References: <351814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351814#issuecomment-2495661271
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 351814`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- ansible_2_15

  :x: 3 packages failed to build:

- ansible-navigator
- python312Packages.ansible-kernel
- python312Packages.ansible-runner <https://gist.github.com/natsukium/b8c4fbdcb12f02252eb3f393d2e4c490>

  :white_check_mark: 59 packages built:

- ansible (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible_2_16
- banking
- changedetection-io
- cve-bin-tool
- home-assistant-component-tests.fints
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-unwrapped
- molecule (python312Packages.molecule)
- napalm
- peering-manager
- pretix
- pretix-banktool
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.djangosaml2
- python311Packages.elementpath
- python311Packages.fints
- python311Packages.ifcopenshell
- python311Packages.molecule
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.pysaml2
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python311Packages.reqif
- python311Packages.sepaxml
- python311Packages.ttp
- python311Packages.xmlschema
- python311Packages.yangson
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-vault-rw
- python312Packages.djangosaml2
- python312Packages.elementpath
- python312Packages.fints
- python312Packages.ifcopenshell
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.pysaml2
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
- python312Packages.reqif
- python312Packages.sepaxml
- ttp (python312Packages.ttp)
- python312Packages.xmlschema
- python312Packages.yangson
- seahub
- strictdoc

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- ansible_2_15

  :x: 9 packages failed to build:

- ansible-navigator
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-unwrapped <https://gist.github.com/natsukium/036658ffa47b57a97f43f285d1833420>
- python312Packages.ansible-kernel
- python312Packages.ansible-runner <https://gist.github.com/natsukium/366562dd0a7d226a0fce27a71418ee6d>

  :white_check_mark: 53 packages built:

- ansible (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible_2_16
- banking
- changedetection-io
- cve-bin-tool
- home-assistant-component-tests.fints
- molecule (python312Packages.molecule)
- napalm
- peering-manager
- pretix
- pretix-banktool
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.djangosaml2
- python311Packages.elementpath
- python311Packages.fints
- python311Packages.ifcopenshell
- python311Packages.molecule
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.pysaml2
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python311Packages.reqif
- python311Packages.sepaxml
- python311Packages.ttp
- python311Packages.xmlschema
- python311Packages.yangson
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-vault-rw
- python312Packages.djangosaml2
- python312Packages.elementpath
- python312Packages.fints
- python312Packages.ifcopenshell
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.pysaml2
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
- python312Packages.reqif
- python312Packages.sepaxml
- ttp (python312Packages.ttp)
- python312Packages.xmlschema
- python312Packages.yangson
- seahub
- strictdoc

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- ansible_2_15
- python311Packages.ifcopenshell
- python312Packages.ifcopenshell
- strictdoc

  :x: 4 packages failed to build:

- banking
- pretix-banktool
- python311Packages.fints <https://gist.github.com/natsukium/33fab01cb49ccded9001cd12d9c15129>
- python312Packages.fints <https://gist.github.com/natsukium/e0dd5bdfb82b91569db95fcf4f8d6dcc>

  :white_check_mark: 45 packages built:

- ansible (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible-navigator
- ansible_2_16
- changedetection-io
- cve-bin-tool
- molecule (python312Packages.molecule)
- napalm
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.djangosaml2
- python311Packages.elementpath
- python311Packages.molecule
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.pysaml2
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python311Packages.reqif
- python311Packages.sepaxml
- python311Packages.ttp
- python311Packages.xmlschema
- python311Packages.yangson
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.djangosaml2
- python312Packages.elementpath
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.pysaml2
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
- python312Packages.reqif
- python312Packages.sepaxml
- ttp (python312Packages.ttp)
- python312Packages.xmlschema
- python312Packages.yangson

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- ansible_2_15
- python311Packages.ifcopenshell
- python312Packages.ifcopenshell
- strictdoc

  :x: 7 packages failed to build:

- banking
- napalm
- pretix-banktool
- python311Packages.fints <https://gist.github.com/natsukium/6b4652048d361027f66f714e8de84d1c>
- python312Packages.fints <https://gist.github.com/natsukium/f40072cde2444f63e26c1b9b30ccef9d>
- python312Packages.napalm
- python312Packages.napalm-hp-procurve

  :white_check_mark: 42 packages built:

- ansible (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible-navigator
- ansible_2_16
- changedetection-io
- cve-bin-tool
- molecule (python312Packages.molecule)
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.djangosaml2
- python311Packages.elementpath
- python311Packages.molecule
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.pysaml2
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python311Packages.reqif
- python311Packages.sepaxml
- python311Packages.ttp
- python311Packages.xmlschema
- python311Packages.yangson
- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.djangosaml2
- python312Packages.elementpath
- python312Packages.pysaml2
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
- python312Packages.reqif
- python312Packages.sepaxml
- ttp (python312Packages.ttp)
- python312Packages.xmlschema
- python312Packages.yangson
