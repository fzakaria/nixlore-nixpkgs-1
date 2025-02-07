From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: disallow packaging plugins that are already in luaPackages
Date: Fri, 07 Feb 2025 22:57:45 +0000
Message-ID: <376370.c2644279531@nixpkgs.nixlore.dev>
In-Reply-To: <376370@nixpkgs.nixlore.dev>
References: <376370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376370#issuecomment-2644279531
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376370`

---
### `x86_64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- lua52Packages.neotest
- lua53Packages.neotest
- lua54Packages.neotest
- lua54Packages.papis-nvim
- lua54Packages.sqlite
- luaPackages.neotest
- luajitPackages.neotest
- vimPlugins.neotest
- vimPlugins.rustaceanvim

  :x: 1 package failed to build:

- vimPlugins.lush-nvim

  :white_check_mark: 33 packages built:

- lua51Packages.neotest
- lua51Packages.papis-nvim
- lua51Packages.sqlite
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.sqlite (lua52Packages.sqlite)
- lua53Packages.papis-nvim
- lua53Packages.sqlite
- luajitPackages.papis-nvim
- luajitPackages.sqlite
- vimPlugins.avante-nvim
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fidget-nvim
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.image-nvim
- vimPlugins.luasnip
- vimPlugins.neorg
- vimPlugins.nui-nvim
- vimPlugins.nvim-cmp
- vimPlugins.nvim-dbee
- vimPlugins.nvim-nio
- vimPlugins.nvim-spectre
- vimPlugins.orgmode
- vimPlugins.papis-nvim
- vimPlugins.plenary-nvim
- vimPlugins.rest-nvim
- vimPlugins.sg-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-manix
- vimPlugins.telescope-nvim
- vimPluginsUpdater

---
### `aarch64-linux`

  :fast_forward: 9 packages marked as broken and skipped:

- lua52Packages.neotest
- lua53Packages.neotest
- lua54Packages.neotest
- lua54Packages.papis-nvim
- lua54Packages.sqlite
- luaPackages.neotest
- luajitPackages.neotest
- vimPlugins.neotest
- vimPlugins.rustaceanvim

  :x: 1 package failed to build:

- vimPlugins.lush-nvim

  :white_check_mark: 33 packages built:

- lua51Packages.neotest
- lua51Packages.papis-nvim
- lua51Packages.sqlite
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.sqlite (lua52Packages.sqlite)
- lua53Packages.papis-nvim
- lua53Packages.sqlite
- luajitPackages.papis-nvim
- luajitPackages.sqlite
- vimPlugins.avante-nvim
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fidget-nvim
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.image-nvim
- vimPlugins.luasnip
- vimPlugins.neorg
- vimPlugins.nui-nvim
- vimPlugins.nvim-cmp
- vimPlugins.nvim-dbee
- vimPlugins.nvim-nio
- vimPlugins.nvim-spectre
- vimPlugins.orgmode
- vimPlugins.papis-nvim
- vimPlugins.plenary-nvim
- vimPlugins.rest-nvim
- vimPlugins.sg-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-manix
- vimPlugins.telescope-nvim
- vimPluginsUpdater

---
### `x86_64-darwin`

  :fast_forward: 7 packages marked as broken and skipped:

- lua52Packages.neotest
- lua53Packages.neotest
- lua54Packages.neotest
- luaPackages.neotest
- luajitPackages.neotest
- vimPlugins.neotest
- vimPlugins.rustaceanvim

  :x: 1 package failed to build:

- vimPlugins.lush-nvim

  :white_check_mark: 34 packages built:

- lua51Packages.neotest
- lua51Packages.papis-nvim
- lua51Packages.sqlite
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.sqlite (lua52Packages.sqlite)
- lua53Packages.papis-nvim
- lua53Packages.sqlite
- lua54Packages.papis-nvim
- lua54Packages.sqlite
- luajitPackages.papis-nvim
- luajitPackages.sqlite
- vimPlugins.avante-nvim
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fidget-nvim
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.image-nvim
- vimPlugins.luasnip
- vimPlugins.neorg
- vimPlugins.nui-nvim
- vimPlugins.nvim-cmp
- vimPlugins.nvim-nio
- vimPlugins.nvim-spectre
- vimPlugins.orgmode
- vimPlugins.papis-nvim
- vimPlugins.plenary-nvim
- vimPlugins.rest-nvim
- vimPlugins.sg-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-manix
- vimPlugins.telescope-nvim
- vimPluginsUpdater

---
### `aarch64-darwin`

  :fast_forward: 7 packages marked as broken and skipped:

- lua52Packages.neotest
- lua53Packages.neotest
- lua54Packages.neotest
- luaPackages.neotest
- luajitPackages.neotest
- vimPlugins.neotest
- vimPlugins.rustaceanvim

  :x: 1 package failed to build:

- vimPlugins.lush-nvim

  :white_check_mark: 34 packages built:

- lua51Packages.neotest
- lua51Packages.papis-nvim
- lua51Packages.sqlite
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.sqlite (lua52Packages.sqlite)
- lua53Packages.papis-nvim
- lua53Packages.sqlite
- lua54Packages.papis-nvim
- lua54Packages.sqlite
- luajitPackages.papis-nvim
- luajitPackages.sqlite
- vimPlugins.avante-nvim
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fidget-nvim
- vimPlugins.fzf-lua
- vimPlugins.gitsigns-nvim
- vimPlugins.image-nvim
- vimPlugins.luasnip
- vimPlugins.neorg
- vimPlugins.nui-nvim
- vimPlugins.nvim-cmp
- vimPlugins.nvim-nio
- vimPlugins.nvim-spectre
- vimPlugins.orgmode
- vimPlugins.papis-nvim
- vimPlugins.plenary-nvim
- vimPlugins.rest-nvim
- vimPlugins.sg-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-manix
- vimPlugins.telescope-nvim
- vimPluginsUpdater
