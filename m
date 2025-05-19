From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-05-18
Date: Mon, 19 May 2025 03:12:33 +0000
Message-ID: <408546.c2889489340@nixpkgs.nixlore.dev>
In-Reply-To: <408546@nixpkgs.nixlore.dev>
References: <408546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408546#issuecomment-2889489340
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408546`
Commit: `cd9860831e9984f2785b4b8919efb433b0804670`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- lua54Packages.neorg
- lua54Packages.neotest
- lua54Packages.papis-nvim

  :x: 1 package failed to build:

- lua53Packages.fzf-lua

  :white_check_mark: 122 packages built:

- lua51Packages.datafile
- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.luacov
- lua51Packages.lualine-nvim
- lua51Packages.luasnip
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.neorg
- lua51Packages.neotest
- lua51Packages.nlua
- lua51Packages.nui-nvim
- lua51Packages.nvim-nio
- lua51Packages.orgmode
- lua51Packages.papis-nvim
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tree-sitter-orgmode
- luaPackages.datafile (lua52Packages.datafile)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.luacov (lua52Packages.luacov)
- luaPackages.luasnip (lua52Packages.luasnip)
- luaPackages.neorg (lua52Packages.neorg)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nlua (lua52Packages.nlua)
- luaPackages.nui-nvim (lua52Packages.nui-nvim)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.datafile
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.luacov
- lua53Packages.luasnip
- lua53Packages.neorg
- lua53Packages.neotest
- lua53Packages.nlua
- lua53Packages.nui-nvim
- lua53Packages.orgmode
- lua53Packages.papis-nvim
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rustaceanvim
- lua53Packages.tree-sitter-orgmode
- lua54Packages.datafile
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.luacov
- lua54Packages.luasnip
- lua54Packages.nlua
- lua54Packages.nui-nvim
- lua54Packages.orgmode
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rustaceanvim
- lua54Packages.tree-sitter-orgmode
- luajitPackages.datafile
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.luacov
- luajitPackages.lualine-nvim
- luajitPackages.luasnip
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.neorg
- luajitPackages.neotest
- luajitPackages.nlua
- luajitPackages.nui-nvim
- luajitPackages.nvim-nio
- luajitPackages.orgmode
- luajitPackages.papis-nvim
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tree-sitter-orgmode
- luarocks-packages-updater
- luarocks-packages-updater.dist
- vimPlugins.avante-nvim
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.luasnip
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neotest
- vimPlugins.nui-nvim
- vimPlugins.nvim-dbee
- vimPlugins.nvim-nio
- vimPlugins.orgmode
- vimPlugins.papis-nvim
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- lua54Packages.neorg
- lua54Packages.neotest
- lua54Packages.papis-nvim

  :white_check_mark: 123 packages built:

- lua51Packages.datafile
- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.luacov
- lua51Packages.lualine-nvim
- lua51Packages.luasnip
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.neorg
- lua51Packages.neotest
- lua51Packages.nlua
- lua51Packages.nui-nvim
- lua51Packages.nvim-nio
- lua51Packages.orgmode
- lua51Packages.papis-nvim
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tree-sitter-orgmode
- luaPackages.datafile (lua52Packages.datafile)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.luacov (lua52Packages.luacov)
- luaPackages.luasnip (lua52Packages.luasnip)
- luaPackages.neorg (lua52Packages.neorg)
- luaPackages.neotest (lua52Packages.neotest)
- luaPackages.nlua (lua52Packages.nlua)
- luaPackages.nui-nvim (lua52Packages.nui-nvim)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.datafile
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.luacov
- lua53Packages.luasnip
- lua53Packages.neorg
- lua53Packages.neotest
- lua53Packages.nlua
- lua53Packages.nui-nvim
- lua53Packages.orgmode
- lua53Packages.papis-nvim
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rustaceanvim
- lua53Packages.tree-sitter-orgmode
- lua54Packages.datafile
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.luacov
- lua54Packages.luasnip
- lua54Packages.nlua
- lua54Packages.nui-nvim
- lua54Packages.orgmode
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rustaceanvim
- lua54Packages.tree-sitter-orgmode
- luajitPackages.datafile
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.luacov
- luajitPackages.lualine-nvim
- luajitPackages.luasnip
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.neorg
- luajitPackages.neotest
- luajitPackages.nlua
- luajitPackages.nui-nvim
- luajitPackages.nvim-nio
- luajitPackages.orgmode
- luajitPackages.papis-nvim
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tree-sitter-orgmode
- luarocks-packages-updater
- luarocks-packages-updater.dist
- vimPlugins.avante-nvim
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.luasnip
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neotest
- vimPlugins.nui-nvim
- vimPlugins.nvim-dbee
- vimPlugins.nvim-nio
- vimPlugins.orgmode
- vimPlugins.papis-nvim
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- lua54Packages.neorg

  :x: 6 packages failed to build:

- lua51Packages.papis-nvim
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- lua53Packages.papis-nvim
- lua54Packages.papis-nvim
- luajitPackages.papis-nvim
- vimPlugins.papis-nvim

  :white_check_mark: 116 packages built:

- lua51Packages.datafile
- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.luacov
- lua51Packages.lualine-nvim
- lua51Packages.luasnip
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.neorg
- lua51Packages.neotest
- lua51Packages.nlua
- lua51Packages.nui-nvim
- lua51Packages.nvim-nio
- lua51Packages.orgmode
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tree-sitter-orgmode
- luaPackages.datafile (lua52Packages.datafile)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.luacov (lua52Packages.luacov)
- luaPackages.luasnip (lua52Packages.luasnip)
- luaPackages.neorg (lua52Packages.neorg)
- luaPackages.nlua (lua52Packages.nlua)
- luaPackages.nui-nvim (lua52Packages.nui-nvim)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.datafile
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.luacov
- lua53Packages.luasnip
- lua53Packages.neorg
- lua53Packages.nlua
- lua53Packages.nui-nvim
- lua53Packages.orgmode
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rustaceanvim
- lua53Packages.tree-sitter-orgmode
- lua54Packages.datafile
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.luacov
- lua54Packages.luasnip
- lua54Packages.nlua
- lua54Packages.nui-nvim
- lua54Packages.orgmode
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rustaceanvim
- lua54Packages.tree-sitter-orgmode
- luajitPackages.datafile
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.luacov
- luajitPackages.lualine-nvim
- luajitPackages.luasnip
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.neorg
- luajitPackages.neotest
- luajitPackages.nlua
- luajitPackages.nui-nvim
- luajitPackages.nvim-nio
- luajitPackages.orgmode
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tree-sitter-orgmode
- luarocks-packages-updater
- luarocks-packages-updater.dist
- vimPlugins.avante-nvim
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.luasnip
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neotest
- vimPlugins.nui-nvim
- vimPlugins.nvim-dbee
- vimPlugins.nvim-nio
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- lua54Packages.neorg

  :x: 6 packages failed to build:

- lua51Packages.papis-nvim
- luaPackages.papis-nvim (lua52Packages.papis-nvim)
- lua53Packages.papis-nvim
- lua54Packages.papis-nvim
- luajitPackages.papis-nvim
- vimPlugins.papis-nvim

  :white_check_mark: 116 packages built:

- lua51Packages.datafile
- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.haskell-tools-nvim
- lua51Packages.luacov
- lua51Packages.lualine-nvim
- lua51Packages.luasnip
- lua51Packages.lz-n
- lua51Packages.lze
- lua51Packages.lzextras
- lua51Packages.lzn-auto-require
- lua51Packages.neorg
- lua51Packages.neotest
- lua51Packages.nlua
- lua51Packages.nui-nvim
- lua51Packages.nvim-nio
- lua51Packages.orgmode
- lua51Packages.pathlib-nvim
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rtp-nvim
- lua51Packages.rustaceanvim
- lua51Packages.tree-sitter-orgmode
- luaPackages.datafile (lua52Packages.datafile)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.luacov (lua52Packages.luacov)
- luaPackages.luasnip (lua52Packages.luasnip)
- luaPackages.neorg (lua52Packages.neorg)
- luaPackages.nlua (lua52Packages.nlua)
- luaPackages.nui-nvim (lua52Packages.nui-nvim)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.datafile
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.haskell-tools-nvim
- lua53Packages.luacov
- lua53Packages.luasnip
- lua53Packages.neorg
- lua53Packages.nlua
- lua53Packages.nui-nvim
- lua53Packages.orgmode
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rustaceanvim
- lua53Packages.tree-sitter-orgmode
- lua54Packages.datafile
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.haskell-tools-nvim
- lua54Packages.luacov
- lua54Packages.luasnip
- lua54Packages.nlua
- lua54Packages.nui-nvim
- lua54Packages.orgmode
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rustaceanvim
- lua54Packages.tree-sitter-orgmode
- luajitPackages.datafile
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.haskell-tools-nvim
- luajitPackages.luacov
- luajitPackages.lualine-nvim
- luajitPackages.luasnip
- luajitPackages.lz-n
- luajitPackages.lze
- luajitPackages.lzextras
- luajitPackages.lzn-auto-require
- luajitPackages.neorg
- luajitPackages.neotest
- luajitPackages.nlua
- luajitPackages.nui-nvim
- luajitPackages.nvim-nio
- luajitPackages.orgmode
- luajitPackages.pathlib-nvim
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rtp-nvim
- luajitPackages.rustaceanvim
- luajitPackages.tree-sitter-orgmode
- luarocks-packages-updater
- luarocks-packages-updater.dist
- vimPlugins.avante-nvim
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim
- vimPlugins.lualine-nvim
- vimPlugins.luasnip
- vimPlugins.lz-n
- vimPlugins.lze
- vimPlugins.lzextras
- vimPlugins.lzn-auto-require
- vimPlugins.neorg
- vimPlugins.neotest
- vimPlugins.nui-nvim
- vimPlugins.nvim-dbee
- vimPlugins.nvim-nio
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rtp-nvim
- vimPlugins.rustaceanvim

---

Error logs: `x86_64-linux`

lua53Packages.fzf-lua
<pre>  15|~      │  1 # https://github.com/CppCXY/EmmyLuaCodeStyle/
  16|~      │  2 # see https://github.com/CppCXY/EmmyLuaCodeSt│
  17|~      │  3 [*.lua]                                      │
  18|~      │  4 # [basic]                                    │
  19|~      │  5                                              │
  20|~      │  6 # optional space/tab                         │
  21|~      │  7 indent_style = space                         │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,3           All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:206
    /build/source/lua/fzf-lua/test/helpers.lua:264
    tests/file/ui_spec.lua:206

make: *** [Makefile:15: test] Error 1</pre>
