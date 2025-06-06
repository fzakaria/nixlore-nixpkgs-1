From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update on 2025-06-05
Date: Fri, 06 Jun 2025 08:17:53 +0000
Message-ID: <414296.c2948463967@nixpkgs.nixlore.dev>
In-Reply-To: <414296@nixpkgs.nixlore.dev>
References: <414296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414296#issuecomment-2948463967
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414296`
Commit: `33ef317f230f36ff0caeef166b1b6953a5f2070f`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- vimPlugins.barbecue-nvim
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- lua51Packages.fzf-lua
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- lua53Packages.fzf-lua
- lua54Packages.fzf-lua
- vimPlugins.fzf-lua

  :white_check_mark: 10 packages built:

- lua51Packages.grug-far-nvim
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.grug-far-nvim
- lua54Packages.grug-far-nvim
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- vimPlugins.barbecue-nvim
- vimPlugins.corePlugins
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim

---
### `x86_64-darwin`

  :white_check_mark: 15 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- vimPlugins.barbecue-nvim
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim

---
### `aarch64-darwin`

  :white_check_mark: 15 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- vimPlugins.barbecue-nvim
- vimPlugins.corePlugins
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.haskell-tools-nvim

---

Error logs: `aarch64-linux`

lua51Packages.fzf-lua
<pre>  15|~      │                                                 │
  16|~      │                                                 │
  17|~      │                                                 │
  18|~      │                                                 │
  19|~      │                                                 │
  20|~      │                                                 │
  21|~      │                                                 │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:206
    /build/source/lua/fzf-lua/test/helpers.lua:264
    tests/file/ui_spec.lua:59

make: *** [Makefile:15: test] Error 1</pre>

luaPackages.fzf-lua
<pre>  15|~      │   1                         │
  16|~      │   2                                             │
  17|~      │   3 # fzf :heart: lua                           │
  18|~      │   4                                             │
  19|~      │   5 ![Neovim version](https://img.shields.io/bad│
  20|~      │   6                                             │
  21|~      │   7 [Quickstart](#quickstart) • [Installation](#│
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
    tests/file/ui_spec.lua:220

make: *** [Makefile:15: test] Error 1</pre>

lua53Packages.fzf-lua
<pre>  15|~      │  1 -- add temp path from scripts/mini.sh in case
  16|~      │  2 local tempdir = vim.trim(vim.fn.system([[sh -
  17|~      │  3 local packpath = os.getenv("PACKPATH") or tem
  18|~      │  4 vim.cmd("set packpath+=" .. packpath)        │
  19|~      │  5                                              │
  20|~      │  6 vim.o.termguicolors = true                   │
  21|~      │  7                                              │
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
    tests/file/ui_spec.lua:220

make: *** [Makefile:15: test] Error 1</pre>

lua54Packages.fzf-lua
<pre>  15|~      │                                                 │
  16|~      │                                                 │
  17|~      │                                                 │
  18|~      │                                                 │
  19|~      │                                                 │
  20|~      │                                                 │
  21|~      │                                                 │
  22|~      ╰─────────────────────────────────────────────────╯
  23|~
  24|[No Name]                                     0,0-1          All
  25|
  26|
  27|
  28|-- TERMINAL --                                1,0-1         All
  Traceback:
    /build/source/lua/fzf-lua/test/screenshot.lua:206
    /build/source/lua/fzf-lua/test/helpers.lua:264
    tests/file/ui_spec.lua:199

make: *** [Makefile:15: test] Error 1</pre>

vimPlugins.fzf-lua
<pre>  14|1111111222222222222222222222222222222222222222222222222222111111
  15|1111111222222222222222222222222222222222222222222222222222111111
  16|1111111222222222222222222222222222222222222222222222222222111111
  17|1111111222222222222222222222222222222222222222222222222222111111
  18|1111111222222222222222222222222222222222222222222222222222111111
  19|1111111222222222222222222222222222222222222222222222222222111111
  20|1111111222222222222222222222222222222222222222222222222222111111
  21|1111111222222222222222222222222222222222222222222222222222111111
  22|1111111222222222222222222222222222222222222222222222222222111111
  23|1111111111111111111111111111111111111111111111111111111111111111
  24|8888888888888888888888888888888888888888888888888888888888888888
  25|0000000000000000000000000000000000000000000000000000000000000000
  26|0000000000000000000000000000000000000000000000000000000000000000
  27|0000000000000000000000000000000000000000000000000000000000000000
  28|99999999999999::::::::::::::::::::::::::::::::::::::::::::::::::
  Traceback:
    /build/source/lua/fzf-lua/test/helpers.lua:241
    tests/file/ui_spec.lua:125

make: *** [Makefile:15: test] Error 1</pre>
