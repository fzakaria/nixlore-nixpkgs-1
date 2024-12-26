From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: fix clang build failure
Date: Thu, 26 Dec 2024 04:31:48 +0000
Message-ID: <368102.c2562143748@nixpkgs.nixlore.dev>
In-Reply-To: <368102@nixpkgs.nixlore.dev>
References: <368102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368102#issuecomment-2562143748
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368102`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- windmill

  :white_check_mark: 17 packages built:

- deno
- era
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

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper

  :x: 1 package failed to build:

- windmill

  :white_check_mark: 13 packages built:

- deno
- era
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
### `x86_64-darwin`

  :white_check_mark: 13 packages built:

- deno
- era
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

  :white_check_mark: 13 packages built:

- deno
- era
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
