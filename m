From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-02-28
Date: Fri, 28 Feb 2025 15:16:09 +0000
Message-ID: <385811.c2690902083@nixpkgs.nixlore.dev>
In-Reply-To: <385811@nixpkgs.nixlore.dev>
References: <385811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385811#issuecomment-2690902083
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385811`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- lua54Packages.nvim-cmp

  :x: 14 packages failed to build:

- lua51Packages.lualine-nvim
- lua51Packages.orgmode
- lua51Packages.teal-language-server
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- lua53Packages.orgmode
- lua53Packages.teal-language-server
- lua54Packages.orgmode
- lua54Packages.teal-language-server
- luajitPackages.lualine-nvim
- luajitPackages.orgmode
- luajitPackages.teal-language-server
- vimPlugins.lualine-nvim
- vimPlugins.orgmode

  :white_check_mark: 56 packages built:

- fennel-ls
- fnlfmt
- lua51Packages.alt-getopt
- lua51Packages.cyan
- lua51Packages.fennel
- lua51Packages.fzf-lua
- lua51Packages.ldbus
- lua51Packages.moonscript
- lua51Packages.nvim-cmp
- lua51Packages.rustaceanvim
- lua51Packages.tree-sitter-orgmode
- luaPackages.alt-getopt (lua52Packages.alt-getopt)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fennel (lua52Packages.fennel)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.ldbus (lua52Packages.ldbus)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.alt-getopt
- lua53Packages.cyan
- lua53Packages.fennel
- lua53Packages.fzf-lua
- lua53Packages.ldbus
- lua53Packages.lualine-nvim
- lua53Packages.moonscript
- lua53Packages.nvim-cmp
- lua53Packages.rustaceanvim
- lua53Packages.tree-sitter-orgmode
- lua54Packages.alt-getopt
- lua54Packages.cyan
- lua54Packages.fennel
- lua54Packages.fzf-lua
- lua54Packages.ldbus
- lua54Packages.lualine-nvim
- lua54Packages.moonscript
- lua54Packages.rustaceanvim
- lua54Packages.tree-sitter-orgmode
- luajitPackages.alt-getopt
- luajitPackages.cyan
- luajitPackages.fennel
- luajitPackages.fzf-lua
- luajitPackages.ldbus
- luajitPackages.moonscript
- luajitPackages.nvim-cmp
- luajitPackages.rustaceanvim
- luajitPackages.tree-sitter-orgmode
- mpvScripts.mpv-webm
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.nvim-cmp
- vimPlugins.rustaceanvim
- vimPlugins.sg-nvim

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- lua54Packages.nvim-cmp

  :x: 14 packages failed to build:

- lua51Packages.lualine-nvim
- lua51Packages.orgmode
- lua51Packages.teal-language-server
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- lua53Packages.orgmode
- lua53Packages.teal-language-server
- lua54Packages.orgmode
- lua54Packages.teal-language-server
- luajitPackages.lualine-nvim
- luajitPackages.orgmode
- luajitPackages.teal-language-server
- vimPlugins.lualine-nvim
- vimPlugins.orgmode

  :white_check_mark: 56 packages built:

- fennel-ls
- fnlfmt
- lua51Packages.alt-getopt
- lua51Packages.cyan
- lua51Packages.fennel
- lua51Packages.fzf-lua
- lua51Packages.ldbus
- lua51Packages.moonscript
- lua51Packages.nvim-cmp
- lua51Packages.rustaceanvim
- lua51Packages.tree-sitter-orgmode
- luaPackages.alt-getopt (lua52Packages.alt-getopt)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fennel (lua52Packages.fennel)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.ldbus (lua52Packages.ldbus)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.alt-getopt
- lua53Packages.cyan
- lua53Packages.fennel
- lua53Packages.fzf-lua
- lua53Packages.ldbus
- lua53Packages.lualine-nvim
- lua53Packages.moonscript
- lua53Packages.nvim-cmp
- lua53Packages.rustaceanvim
- lua53Packages.tree-sitter-orgmode
- lua54Packages.alt-getopt
- lua54Packages.cyan
- lua54Packages.fennel
- lua54Packages.fzf-lua
- lua54Packages.ldbus
- lua54Packages.lualine-nvim
- lua54Packages.moonscript
- lua54Packages.rustaceanvim
- lua54Packages.tree-sitter-orgmode
- luajitPackages.alt-getopt
- luajitPackages.cyan
- luajitPackages.fennel
- luajitPackages.fzf-lua
- luajitPackages.ldbus
- luajitPackages.moonscript
- luajitPackages.nvim-cmp
- luajitPackages.rustaceanvim
- luajitPackages.tree-sitter-orgmode
- mpvScripts.mpv-webm
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.nvim-cmp
- vimPlugins.rustaceanvim
- vimPlugins.sg-nvim

---
### `x86_64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- lua54Packages.nvim-cmp

  :x: 14 packages failed to build:

- lua51Packages.lualine-nvim
- lua51Packages.orgmode
- lua51Packages.teal-language-server
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- lua53Packages.orgmode
- lua53Packages.teal-language-server
- lua54Packages.orgmode
- lua54Packages.teal-language-server
- luajitPackages.lualine-nvim
- luajitPackages.orgmode
- luajitPackages.teal-language-server
- vimPlugins.lualine-nvim
- vimPlugins.orgmode

  :white_check_mark: 56 packages built:

- fennel-ls
- fnlfmt
- lua51Packages.alt-getopt
- lua51Packages.cyan
- lua51Packages.fennel
- lua51Packages.fzf-lua
- lua51Packages.ldbus
- lua51Packages.moonscript
- lua51Packages.nvim-cmp
- lua51Packages.rustaceanvim
- lua51Packages.tree-sitter-orgmode
- luaPackages.alt-getopt (lua52Packages.alt-getopt)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fennel (lua52Packages.fennel)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.ldbus (lua52Packages.ldbus)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.alt-getopt
- lua53Packages.cyan
- lua53Packages.fennel
- lua53Packages.fzf-lua
- lua53Packages.ldbus
- lua53Packages.lualine-nvim
- lua53Packages.moonscript
- lua53Packages.nvim-cmp
- lua53Packages.rustaceanvim
- lua53Packages.tree-sitter-orgmode
- lua54Packages.alt-getopt
- lua54Packages.cyan
- lua54Packages.fennel
- lua54Packages.fzf-lua
- lua54Packages.ldbus
- lua54Packages.lualine-nvim
- lua54Packages.moonscript
- lua54Packages.rustaceanvim
- lua54Packages.tree-sitter-orgmode
- luajitPackages.alt-getopt
- luajitPackages.cyan
- luajitPackages.fennel
- luajitPackages.fzf-lua
- luajitPackages.ldbus
- luajitPackages.moonscript
- luajitPackages.nvim-cmp
- luajitPackages.rustaceanvim
- luajitPackages.tree-sitter-orgmode
- mpvScripts.mpv-webm
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.nvim-cmp
- vimPlugins.rustaceanvim
- vimPlugins.sg-nvim

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- lua54Packages.nvim-cmp

  :x: 14 packages failed to build:

- lua51Packages.lualine-nvim
- lua51Packages.orgmode
- lua51Packages.teal-language-server
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.teal-language-server (lua52Packages.teal-language-server)
- lua53Packages.orgmode
- lua53Packages.teal-language-server
- lua54Packages.orgmode
- lua54Packages.teal-language-server
- luajitPackages.lualine-nvim
- luajitPackages.orgmode
- luajitPackages.teal-language-server
- vimPlugins.lualine-nvim
- vimPlugins.orgmode

  :white_check_mark: 56 packages built:

- fennel-ls
- fnlfmt
- lua51Packages.alt-getopt
- lua51Packages.cyan
- lua51Packages.fennel
- lua51Packages.fzf-lua
- lua51Packages.ldbus
- lua51Packages.moonscript
- lua51Packages.nvim-cmp
- lua51Packages.rustaceanvim
- lua51Packages.tree-sitter-orgmode
- luaPackages.alt-getopt (lua52Packages.alt-getopt)
- luaPackages.cyan (lua52Packages.cyan)
- luaPackages.fennel (lua52Packages.fennel)
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.ldbus (lua52Packages.ldbus)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.alt-getopt
- lua53Packages.cyan
- lua53Packages.fennel
- lua53Packages.fzf-lua
- lua53Packages.ldbus
- lua53Packages.lualine-nvim
- lua53Packages.moonscript
- lua53Packages.nvim-cmp
- lua53Packages.rustaceanvim
- lua53Packages.tree-sitter-orgmode
- lua54Packages.alt-getopt
- lua54Packages.cyan
- lua54Packages.fennel
- lua54Packages.fzf-lua
- lua54Packages.ldbus
- lua54Packages.lualine-nvim
- lua54Packages.moonscript
- lua54Packages.rustaceanvim
- lua54Packages.tree-sitter-orgmode
- luajitPackages.alt-getopt
- luajitPackages.cyan
- luajitPackages.fennel
- luajitPackages.fzf-lua
- luajitPackages.ldbus
- luajitPackages.moonscript
- luajitPackages.nvim-cmp
- luajitPackages.rustaceanvim
- luajitPackages.tree-sitter-orgmode
- mpvScripts.mpv-webm
- vimPlugins.cmp-async-path
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.nvim-cmp
- vimPlugins.rustaceanvim
- vimPlugins.sg-nvim
