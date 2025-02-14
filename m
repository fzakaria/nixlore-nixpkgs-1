From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible_2_16: fix build, ansible_2_17: use correct version
Date: Fri, 14 Feb 2025 16:29:50 +0000
Message-ID: <381523.c2659774990@nixpkgs.nixlore.dev>
In-Reply-To: <381523@nixpkgs.nixlore.dev>
References: <381523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381523#issuecomment-2659774990
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 381523`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- ansible-later
- ansible-later.dist
- ansible-navigator
- ansible-navigator.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist

  :white_check_mark: 19 packages built:

- ansible (ansible_2_18 ,python312Packages.ansible-core)
- ansible-lint
- ansible-lint.dist
- ansible.dist (ansible_2_18.dist ,python312Packages.ansible-core.dist)
- ansible_2_16
- ansible_2_16.dist
- ansible_2_17
- ansible_2_17.dist
- molecule (python312Packages.molecule)
- molecule.dist (python312Packages.molecule.dist)
- python312Packages.ansible-compat
- python312Packages.ansible-compat.dist
- python312Packages.ansible-vault-rw
- python312Packages.ansible-vault-rw.dist
- python312Packages.pytest-ansible
- python312Packages.pytest-ansible.dist
- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- scap-security-guide
