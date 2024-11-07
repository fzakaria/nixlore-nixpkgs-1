From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible_2_15: drop, ansible: 2.17.5 -> 2.17.6
Date: Thu, 07 Nov 2024 17:03:22 +0000
Message-ID: <354258.c2462777499@nixpkgs.nixlore.dev>
In-Reply-To: <354258@nixpkgs.nixlore.dev>
References: <354258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354258#issuecomment-2462777499
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354258`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- ansible-lint
- ansible-navigator
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat <https://gist.github.com/natsukium/0e6284b5302a9a310804413aed314119>
- python311Packages.ansible-kernel
- python311Packages.ansible-runner <https://gist.github.com/natsukium/572f7c0ec6585ecf8c4ae51051b7423c>
- python311Packages.molecule
- python311Packages.pytest-ansible
- python312Packages.ansible-compat <https://gist.github.com/natsukium/88bd947f825fdc516b23583c1c50468c>
- python312Packages.ansible-kernel
- python312Packages.ansible-runner <https://gist.github.com/natsukium/bb11e06887373f56833b384bda0eddbb>
- python312Packages.pytest-ansible

  :white_check_mark: 9 packages built:

- ansible (python312Packages.ansible-core)
- ansible-later
- ansible_2_16
- ansible_2_17
- python311Packages.ansible-core
- python311Packages.ansible-vault-rw
- python311Packages.pytest-testinfra
- python312Packages.ansible-vault-rw
- python312Packages.pytest-testinfra

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- ansible-lint
- ansible-navigator
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat <https://gist.github.com/natsukium/402f60a05b5942ed0a84d302f2f96e1e>
- python311Packages.ansible-kernel
- python311Packages.ansible-runner <https://gist.github.com/natsukium/19d7ffbca4a970d99fd631c7031a1451>
- python311Packages.molecule
- python311Packages.pytest-ansible
- python312Packages.ansible-compat <https://gist.github.com/natsukium/a88aae7188ebebbb0135adb9b7bffa5c>
- python312Packages.ansible-kernel
- python312Packages.ansible-runner <https://gist.github.com/natsukium/df5cfe675f80c64531500a9292d24656>
- python312Packages.pytest-ansible

  :white_check_mark: 9 packages built:

- ansible (python312Packages.ansible-core)
- ansible-later
- ansible_2_16
- ansible_2_17
- python311Packages.ansible-core
- python311Packages.ansible-vault-rw
- python311Packages.pytest-testinfra
- python312Packages.ansible-vault-rw
- python312Packages.pytest-testinfra

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- ansible-later

  :x: 8 packages failed to build:

- ansible-lint
- ansible-navigator
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat <https://gist.github.com/natsukium/d4a63e1f0252a1db184af1e42e23781c>
- python311Packages.molecule
- python311Packages.pytest-ansible
- python312Packages.ansible-compat <https://gist.github.com/natsukium/d393e639a793b4b6e9622f72c190cafb>
- python312Packages.pytest-ansible

  :white_check_mark: 12 packages built:

- ansible (python312Packages.ansible-core)
- ansible_2_16
- ansible_2_17
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.pytest-testinfra
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.pytest-testinfra

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- ansible-later

  :x: 8 packages failed to build:

- ansible-lint
- ansible-navigator
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat <https://gist.github.com/natsukium/7e1c76b2faade984f6a3d70bf2bdfe49>
- python311Packages.molecule
- python311Packages.pytest-ansible
- python312Packages.ansible-compat <https://gist.github.com/natsukium/8e56d25ca9afeae8c1982dd7ad8db15d>
- python312Packages.pytest-ansible

  :white_check_mark: 12 packages built:

- ansible (python312Packages.ansible-core)
- ansible_2_16
- ansible_2_17
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.pytest-testinfra
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.pytest-testinfra
