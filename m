From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.elementpath: 4.3.0 -> 4.4.0
Date: Thu, 28 Mar 2024 21:13:24 +0000
Message-ID: <299840.c2026137980@nixpkgs.nixlore.dev>
In-Reply-To: <299840@nixpkgs.nixlore.dev>
References: <299840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299840#issuecomment-2026137980
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 299840` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- python312Packages.ansible
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-core
- python312Packages.ansible-core.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.ansible.dist
- python312Packages.molecule
- python312Packages.molecule.dist
- python312Packages.napalm
- python312Packages.napalm-hp-procurve
- python312Packages.napalm-hp-procurve.dist
- python312Packages.napalm.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist

  86 packages built:

- ansible (python311Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (python311Packages.ansible-core.dist)
- ansible_2_14
- ansible_2_14.dist
- ansible_2_15
- ansible_2_15.dist
- banking
- cve-bin-tool
- cve-bin-tool.dist
- home-assistant-component-tests.fints
- kargo
- kargo.dist
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- molecule (python311Packages.molecule)
- molecule.dist (python311Packages.molecule.dist)
- napalm
- napalm.dist
- peering-manager
- pretix
- pretix.dist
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
- python311Packages.elementpath
- python311Packages.elementpath.dist
- python311Packages.fints
- python311Packages.fints.dist
- python311Packages.napalm
- python311Packages.napalm-hp-procurve
- python311Packages.napalm-hp-procurve.dist
- python311Packages.napalm.dist
- python311Packages.pysaml2
- python311Packages.pysaml2.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
- python311Packages.reqif
- python311Packages.reqif.dist
- python311Packages.sepaxml
- python311Packages.sepaxml.dist
- ttp (python311Packages.ttp)
- ttp.dist (python311Packages.ttp.dist)
- python311Packages.xmlschema
- python311Packages.xmlschema.dist
- python311Packages.yangson
- python311Packages.yangson.dist
- python312Packages.elementpath
- python312Packages.elementpath.dist
- python312Packages.fints
- python312Packages.fints.dist
- python312Packages.pysaml2
- python312Packages.pysaml2.dist
- python312Packages.reqif
- python312Packages.reqif.dist
- python312Packages.sepaxml
- python312Packages.sepaxml.dist
- python312Packages.ttp
- python312Packages.ttp.dist
- python312Packages.xmlschema
- python312Packages.xmlschema.dist
- python312Packages.yangson
- python312Packages.yangson.dist
- strictdoc
- strictdoc.dist
