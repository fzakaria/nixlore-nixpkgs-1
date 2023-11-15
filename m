From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible: 8.4.0 -> 8.6.0
Date: Wed, 15 Nov 2023 03:18:19 +0000
Message-ID: <266277.c1811745122@nixpkgs.nixlore.dev>
In-Reply-To: <266277@nixpkgs.nixlore.dev>
References: <266277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266277#issuecomment-1811745122
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266277` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.pytest-testinfra
- python310Packages.pytest-testinfra.dist

  44 packages built:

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
- kargo
- kargo.dist
- molecule (python311Packages.molecule)
- molecule.dist (python311Packages.molecule.dist)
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
- python310Packages.molecule
- python310Packages.molecule.dist
- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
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
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
