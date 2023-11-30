From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.yamllint: 1.32.0 -> 1.33.0
Date: Thu, 30 Nov 2023 18:42:49 +0000
Message-ID: <268288.c1834356512@nixpkgs.nixlore.dev>
In-Reply-To: <268288@nixpkgs.nixlore.dev>
References: <268288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268288#issuecomment-1834356512
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 268288` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- napalm
- napalm.dist
- python310Packages.napalm-hp-procurve
- python310Packages.napalm-hp-procurve.dist
- python310Packages.netutils
- python310Packages.netutils.dist
- python311Packages.napalm-hp-procurve
- python311Packages.napalm-hp-procurve.dist
- python311Packages.netutils
- python311Packages.netutils.dist

  85 packages built:

- ansible (ansible_2_15 ,python311Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (ansible_2_15.dist ,python311Packages.ansible-core.dist)
- ansible_2_13
- ansible_2_13.dist
- ansible_2_14
- ansible_2_14.dist
- chart-testing
- fdroidserver
- fdroidserver.dist
- kargo
- kargo.dist
- molecule (python311Packages.molecule)
- molecule.dist (python311Packages.molecule.dist)
- mozillavpn
- mozphab
- mozphab.dist
- peering-manager
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-core
- python310Packages.ansible-core.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.ansible-vault-rw
- python310Packages.ansible-vault-rw.dist
- python310Packages.ansible.dist
- python310Packages.glean-parser
- python310Packages.glean-parser.dist
- python310Packages.glean-sdk
- python310Packages.glean-sdk.dist
- python310Packages.junos-eznc
- python310Packages.junos-eznc.dist
- python310Packages.molecule
- python310Packages.molecule.dist
- python310Packages.napalm
- python310Packages.napalm.dist
- python310Packages.netmiko
- python310Packages.netmiko.dist
- python310Packages.ntc-templates
- python310Packages.ntc-templates.dist
- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python310Packages.pytest-testinfra
- python310Packages.pytest-testinfra.dist
- python310Packages.ttp
- python310Packages.ttp.dist
- python310Packages.yamllint
- python310Packages.yamllint.dist
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible-vault-rw
- python311Packages.ansible-vault-rw.dist
- python311Packages.ansible.dist
- python311Packages.glean-parser
- python311Packages.glean-parser.dist
- python311Packages.glean-sdk
- python311Packages.glean-sdk.dist
- python311Packages.junos-eznc
- python311Packages.junos-eznc.dist
- python311Packages.napalm
- python311Packages.napalm.dist
- python311Packages.netmiko
- python311Packages.netmiko.dist
- python311Packages.ntc-templates
- python311Packages.ntc-templates.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
- ttp (python311Packages.ttp)
- ttp.dist (python311Packages.ttp.dist)
- yamllint (python311Packages.yamllint)
- yamllint.dist (python311Packages.yamllint.dist)
