From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.19.3 -> 2.22.1, add misilelab to maintainers
Date: Sun, 29 Dec 2024 14:26:02 +0000
Message-ID: <368557.c2564741458@nixpkgs.nixlore.dev>
In-Reply-To: <368557@nixpkgs.nixlore.dev>
References: <368557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368557#issuecomment-2564741458
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368557`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- ansible <https://gist.github.com/natsukium/e0a10a80c17b10d5cfafbf96e32c2a68> (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible-navigator
- ansible_2_16 <https://gist.github.com/natsukium/21d77c1485f7fc1dc3235a1937243178>
- molecule (python312Packages.molecule)
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra

  :white_check_mark: 4 packages built:

- mcdreforged
- pdm
- python312Packages.resolvelib
- python313Packages.resolvelib

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- ansible <https://gist.github.com/natsukium/615457544adeb392023b97040552bfee> (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible-navigator
- ansible_2_16 <https://gist.github.com/natsukium/982339375de7e9f276ef8218e2bbba53>
- molecule (python312Packages.molecule)
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra

  :white_check_mark: 4 packages built:

- mcdreforged
- pdm
- python312Packages.resolvelib
- python313Packages.resolvelib

---
### `x86_64-darwin`

  :x: 12 packages failed to build:

- ansible <https://gist.github.com/natsukium/181105be0eb2656dca5bbd61ae6155d9> (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible-navigator
- ansible_2_16 <https://gist.github.com/natsukium/fb2dec8e4139e7d0ebdd00120e74d7ec>
- molecule (python312Packages.molecule)
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra

  :white_check_mark: 4 packages built:

- mcdreforged
- pdm
- python312Packages.resolvelib
- python313Packages.resolvelib

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- ansible <https://gist.github.com/natsukium/d62a4f56561784594eb8311bb740ce73> (ansible_2_17 ,python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible-navigator
- ansible_2_16 <https://gist.github.com/natsukium/b64727ee73fc435f936427ae394b1977>
- molecule (python312Packages.molecule)
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra

  :white_check_mark: 4 packages built:

- mcdreforged
- pdm
- python312Packages.resolvelib
- python313Packages.resolvelib
