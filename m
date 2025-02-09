From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Sun, 09 Feb 2025 20:08:44 +0000
Message-ID: <380691.c2646564696@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-2646564696
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380691`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- vimPlugins.neotest-dart
- vimPlugins.one-nvim

  :x: 4 packages failed to build:

- astroid
- vimPlugins.nvim-dbee
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.vim-hexokinase

  :white_check_mark: 35 packages built:

- nixpkgs-manual
- spacevim
- vim-full
- vim-full.xxd
- vimPlugins.YouCompleteMe
- vimPlugins.aw-watcher-vim
- vimPlugins.block-nvim
- vimPlugins.blueballs-neovim
- vimPlugins.bufresize-nvim
- vimPlugins.concealedyank-vim
- vimPlugins.coq-artifacts
- vimPlugins.deoplete-zsh
- vimPlugins.fcitx-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.hlint-refactor-vim
- vimPlugins.hoon-vim
- vimPlugins.incsearch-easymotion-vim
- vimPlugins.jedi-vim
- vimPlugins.lspecho-nvim
- vimPlugins.mark-radar-nvim
- vimPlugins.shabadou-vim
- vimPlugins.smartyank-nvim
- vimPlugins.sved
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.templ-vim
- vimPlugins.vCoolor-vim
- vimPlugins.vim-hocon
- vimPlugins.vim-leader-guide
- vimPlugins.vim-textobj-multiblock
- vimPlugins.vim-tsx
- vimPlugins.vimacs
- vimPlugins.vimsence
- vimPlugins.vissort-vim
- vimPluginsUpdater
- vimacs

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- vimPlugins.neotest-dart
- vimPlugins.one-nvim

  :x: 4 packages failed to build:

- astroid
- vimPlugins.nvim-dbee
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.vim-hexokinase

  :white_check_mark: 35 packages built:

- nixpkgs-manual
- spacevim
- vim-full
- vim-full.xxd
- vimPlugins.YouCompleteMe
- vimPlugins.aw-watcher-vim
- vimPlugins.block-nvim
- vimPlugins.blueballs-neovim
- vimPlugins.bufresize-nvim
- vimPlugins.concealedyank-vim
- vimPlugins.coq-artifacts
- vimPlugins.deoplete-zsh
- vimPlugins.fcitx-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.hlint-refactor-vim
- vimPlugins.hoon-vim
- vimPlugins.incsearch-easymotion-vim
- vimPlugins.jedi-vim
- vimPlugins.lspecho-nvim
- vimPlugins.mark-radar-nvim
- vimPlugins.shabadou-vim
- vimPlugins.smartyank-nvim
- vimPlugins.sved
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.templ-vim
- vimPlugins.vCoolor-vim
- vimPlugins.vim-hocon
- vimPlugins.vim-leader-guide
- vimPlugins.vim-textobj-multiblock
- vimPlugins.vim-tsx
- vimPlugins.vimacs
- vimPlugins.vimsence
- vimPlugins.vissort-vim
- vimPluginsUpdater
- vimacs

---
### `x86_64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- vimPlugins.neotest-dart
- vimPlugins.one-nvim

  :x: 3 packages failed to build:

- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.vim-hexokinase
- vimacs

  :white_check_mark: 36 packages built:

- nixpkgs-manual
- spacevim
- vim-darwin
- vim-darwin.xxd
- vim-full
- vim-full.xxd
- vimPlugins.YouCompleteMe
- vimPlugins.aw-watcher-vim
- vimPlugins.block-nvim
- vimPlugins.blueballs-neovim
- vimPlugins.bufresize-nvim
- vimPlugins.concealedyank-vim
- vimPlugins.coq-artifacts
- vimPlugins.deoplete-zsh
- vimPlugins.fcitx-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.hlint-refactor-vim
- vimPlugins.hoon-vim
- vimPlugins.incsearch-easymotion-vim
- vimPlugins.jedi-vim
- vimPlugins.lspecho-nvim
- vimPlugins.mark-radar-nvim
- vimPlugins.shabadou-vim
- vimPlugins.smartyank-nvim
- vimPlugins.sved
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.templ-vim
- vimPlugins.vCoolor-vim
- vimPlugins.vim-hocon
- vimPlugins.vim-leader-guide
- vimPlugins.vim-textobj-multiblock
- vimPlugins.vim-tsx
- vimPlugins.vimacs
- vimPlugins.vimsence
- vimPlugins.vissort-vim
- vimPluginsUpdater

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- vimPlugins.neotest-dart
- vimPlugins.one-nvim

  :x: 3 packages failed to build:

- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.vim-hexokinase
- vimacs

  :white_check_mark: 36 packages built:

- nixpkgs-manual
- spacevim
- vim-darwin
- vim-darwin.xxd
- vim-full
- vim-full.xxd
- vimPlugins.YouCompleteMe
- vimPlugins.aw-watcher-vim
- vimPlugins.block-nvim
- vimPlugins.blueballs-neovim
- vimPlugins.bufresize-nvim
- vimPlugins.concealedyank-vim
- vimPlugins.coq-artifacts
- vimPlugins.deoplete-zsh
- vimPlugins.fcitx-vim
- vimPlugins.git-worktree-nvim
- vimPlugins.hlint-refactor-vim
- vimPlugins.hoon-vim
- vimPlugins.incsearch-easymotion-vim
- vimPlugins.jedi-vim
- vimPlugins.lspecho-nvim
- vimPlugins.mark-radar-nvim
- vimPlugins.shabadou-vim
- vimPlugins.smartyank-nvim
- vimPlugins.sved
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.templ-vim
- vimPlugins.vCoolor-vim
- vimPlugins.vim-hocon
- vimPlugins.vim-leader-guide
- vimPlugins.vim-textobj-multiblock
- vimPlugins.vim-tsx
- vimPlugins.vimacs
- vimPlugins.vimsence
- vimPlugins.vissort-vim
- vimPluginsUpdater
