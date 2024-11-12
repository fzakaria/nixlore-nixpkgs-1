From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible_2_15: drop, ansible: 2.17.5 -> 2.17.6
Date: Tue, 12 Nov 2024 07:34:36 +0000
Message-ID: <354258.c2469794423@nixpkgs.nixlore.dev>
In-Reply-To: <354258@nixpkgs.nixlore.dev>
References: <354258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354258#issuecomment-2469794423
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354258`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python311Packages.ansible-kernel
- python311Packages.ansible-runner <https://gist.github.com/natsukium/89a1fa2c4999ad53472b598d658e92ff>

  :white_check_mark: 42 packages built:

- ansible (python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible-navigator
- ansible_2_16
- buildkite-agent
- deno
- era
- gaphor
- home-assistant-component-tests.fujitsu_fglair
- lightworks
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-vault-rw
- python311Packages.ayla-iot-unofficial
- python311Packages.molecule
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.ayla-iot-unofficial
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.vim-pluto
- windmill

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper

  :x: 3 packages failed to build:

- ansible-navigator
- python312Packages.ansible-kernel
- python312Packages.ansible-runner <https://gist.github.com/natsukium/9b2dd991d497f087bb5409f5200f8af1>

  :white_check_mark: 36 packages built:

- ansible (python312Packages.ansible-core)
- ansible-later
- ansible-lint
- ansible_2_16
- buildkite-agent
- deno
- era
- gaphor
- home-assistant-component-tests.fujitsu_fglair
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.ayla-iot-unofficial
- python311Packages.molecule
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python312Packages.ansible-compat
- python312Packages.ansible-vault-rw
- python312Packages.ayla-iot-unofficial
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
- quarto
- quartoMinimal
- silverbullet
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.vim-pluto
- windmill

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- ansible-later

  :white_check_mark: 36 packages built:

- ansible (python312Packages.ansible-core)
- ansible-lint
- ansible-navigator
- ansible_2_16
- buildkite-agent
- deno
- era
- gitoxide
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.ayla-iot-unofficial
- python311Packages.molecule
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.ayla-iot-unofficial
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
- quarto
- quartoMinimal
- silverbullet
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.vim-pluto

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- ansible-later

  :white_check_mark: 36 packages built:

- ansible (python312Packages.ansible-core)
- ansible-lint
- ansible-navigator
- ansible_2_16
- buildkite-agent
- deno
- era
- gitoxide
- molecule (python312Packages.molecule)
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-runner
- python311Packages.ansible-vault-rw
- python311Packages.ayla-iot-unofficial
- python311Packages.molecule
- python311Packages.pytest-ansible
- python311Packages.pytest-testinfra
- python312Packages.ansible-compat
- python312Packages.ansible-kernel
- python312Packages.ansible-runner
- python312Packages.ansible-vault-rw
- python312Packages.ayla-iot-unofficial
- python312Packages.pytest-ansible
- python312Packages.pytest-testinfra
- quarto
- quartoMinimal
- silverbullet
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.vim-pluto
