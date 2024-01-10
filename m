From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ansible_2_16: init at 2.16.2; ansible_2_13: remove
Date: Wed, 10 Jan 2024 12:28:29 +0000
Message-ID: <277719.c1884757846@nixpkgs.nixlore.dev>
In-Reply-To: <277719@nixpkgs.nixlore.dev>
References: <277719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277719#issuecomment-1884757846
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277719` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist

  34 packages built:

- ansible (ansible_2_16 ,python311Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (ansible_2_16.dist ,python311Packages.ansible-core.dist)
- kargo
- kargo.dist
- molecule (python311Packages.molecule)
- molecule.dist (python311Packages.molecule.dist)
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
- python310Packages.molecule
- python310Packages.molecule.dist
- python310Packages.pytest-testinfra
- python310Packages.pytest-testinfra.dist
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible-vault-rw
- python311Packages.ansible-vault-rw.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
