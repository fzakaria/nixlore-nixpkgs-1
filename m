From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-05-18
Date: Mon, 19 May 2025 02:39:02 +0000
Message-ID: <408546.c2889449842@nixpkgs.nixlore.dev>
In-Reply-To: <408546@nixpkgs.nixlore.dev>
References: <408546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408546#issuecomment-2889449842
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408546`
Commit: `211bea50c967bb3e04ba2de01ae9d977dc8f2b87`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- lua54Packages.neorg
- lua54Packages.neotest
- lua54Packages.papis-nvim

  :x: 6 packages failed to build:

- lua51Packages.fzf-lua
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- lua53Packages.fzf-lua
- lua54Packages.fzf-lua
- luajitPackages.fzf-lua
- vimPlugins.fzf-lua

  :white_check_mark: 117 packages built:

- lua51Packages.datafile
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

  :x: 7 packages failed to build:

- lua51Packages.fzf-lua
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.neotest (lua52Packages.neotest)
- lua53Packages.fzf-lua
- lua54Packages.fzf-lua
- luajitPackages.fzf-lua
- vimPlugins.fzf-lua

  :white_check_mark: 116 packages built:

- lua51Packages.datafile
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
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.haskell-tools-nvim (lua52Packages.haskell-tools-nvim)
- luaPackages.luacov (lua52Packages.luacov)
- luaPackages.luasnip (lua52Packages.luasnip)
- luaPackages.neorg (lua52Packages.neorg)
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

lua51Packages.fzf-lua
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
substituteStream() in derivation lua5.1-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

luaPackages.fzf-lua
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
substituteStream() in derivation lua5.2-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

lua53Packages.fzf-lua
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
substituteStream() in derivation lua5.3-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

lua54Packages.fzf-lua
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
substituteStream() in derivation lua5.4-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

luajitPackages.fzf-lua
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
substituteStream() in derivation luajit2.1-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

---

Error logs: `aarch64-linux`

lua51Packages.fzf-lua
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
substituteStream() in derivation lua5.1-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

luaPackages.fzf-lua
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
substituteStream() in derivation lua5.2-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

luaPackages.neotest
<pre>Success ||      neotest client running tests attaching with child
Success ||      neotest client running tests stopping with position
Success ||      neotest client running tests stopping with child
Success ||      neotest client running tests with streamed results streams output data
Success ||      neotest client running tests with streamed results emits streamed results
Success ||      neotest client running tests with streamed results attaches position
Success ||      neotest client running tests filling results fills results for dir from child files
Success ||      neotest client running tests filling results fills results for files from child files
Success ||      neotest client running tests filling results fills empty file as skipped
Success ||      neotest client running tests filling results fills results for namespaces from child tests
Success ||      neotest client running tests filling results fills test and namespace results fromm failed files

Success:        33
Failed :        0
Errors :        0
========================================

========================================
Testing:        /build/source/tests/unit/types/tree_spec.lua
Success ||      neotest tree p</pre>

lua53Packages.fzf-lua
<pre>https://cache.nixos.org/nar/1mh9hs22arpvff45ld5vjnd46jrqaqjy4v4i00r98z9ii6hwk54g.nar.xz
https://cache.nixos.org/nar/04f856rii2ql7jpa6vm0vvm68pbjg1n3gs81wpdnhdz2fxhr2x2r.nar.xz
https://cache.nixos.org/0w15n0wj5a8vj0r7nz8c3yxf4r6gs68x.narinfo
structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
substituteStream() in derivation lua5.3-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

lua54Packages.fzf-lua
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
substituteStream() in derivation lua5.4-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>

luajitPackages.fzf-lua
<pre>https://cache.nixos.org/nar/1ni3l3ajbj8vwclssh9nj94xk11mg97fv4a8g6cfvwlgcgpml94y.nar.xz
https://cache.nixos.org/nar/0kzhlf5j296nzsk2cq9a7axvnxas67x2b36mp25gnwf22ry610x0.nar.xz
https://cache.nixos.org/aybzvvd81sy024rdzmawq7yh1bafz92h.narinfo
structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/syckf1sggabdlixmlg9a9nw9fz0ypz47-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
substituteStream() in derivation luajit2.1-fzf-lua-0.0.1896-1: ERROR: pattern 111 doesn't match anything in file 'tests/screenshots/tests-file-ui_spec.lua---files()---executable---1-+-args-{-'fd'-}'</pre>
