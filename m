From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: update on 2025-06-19
Date: Fri, 20 Jun 2025 06:48:34 +0000
Message-ID: <418045.c2989988717@nixpkgs.nixlore.dev>
In-Reply-To: <418045@nixpkgs.nixlore.dev>
References: <418045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418045#issuecomment-2989988717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418045`
Commit: `5ffefa89018308244d221e02575904abb2b073b2`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- lua53Packages.rocks-dev-nvim
- lua54Packages.rocks-dev-nvim

  :white_check_mark: 115 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-session
- lua51Packages.lua-rtoml
- lua51Packages.lualine-nvim
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.luarocks-build-treesitter-parser
- lua51Packages.luarocks-build-treesitter-parser-cpp
- lua51Packages.orgmode
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- lua51Packages.tree-sitter-http
- lua51Packages.tree-sitter-norg
- lua51Packages.tree-sitter-orgmode
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- luaPackages.lua-rtoml (lua52Packages.lua-rtoml)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.luarocks-build-treesitter-parser (lua52Packages.luarocks-build-treesitter-parser)
- luaPackages.luarocks-build-treesitter-parser-cpp (lua52Packages.luarocks-build-treesitter-parser-cpp)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.rest-nvim (lua52Packages.rest-nvim)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- luaPackages.tree-sitter-http (lua52Packages.tree-sitter-http)
- luaPackages.tree-sitter-norg (lua52Packages.tree-sitter-norg)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-session
- lua53Packages.lua-rtoml
- lua53Packages.lualine-nvim
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.luarocks-build-treesitter-parser
- lua53Packages.luarocks-build-treesitter-parser-cpp
- lua53Packages.orgmode
- lua53Packages.rest-nvim
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.sofa
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua53Packages.tree-sitter-http
- lua53Packages.tree-sitter-norg
- lua53Packages.tree-sitter-orgmode
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.lua-resty-openidc
- lua54Packages.lua-resty-session
- lua54Packages.lua-rtoml
- lua54Packages.lualine-nvim
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.luarocks-build-treesitter-parser
- lua54Packages.luarocks-build-treesitter-parser-cpp
- lua54Packages.orgmode
- lua54Packages.rest-nvim
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.sofa
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- lua54Packages.tree-sitter-http
- lua54Packages.tree-sitter-norg
- lua54Packages.tree-sitter-orgmode
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-session
- luajitPackages.lua-rtoml
- luajitPackages.lualine-nvim
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.luarocks-build-treesitter-parser
- luajitPackages.luarocks-build-treesitter-parser-cpp
- luajitPackages.orgmode
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- luajitPackages.tree-sitter-http
- luajitPackages.tree-sitter-norg
- luajitPackages.tree-sitter-orgmode
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rustaceanvim

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- lua53Packages.rocks-dev-nvim
- lua54Packages.rocks-dev-nvim

  :white_check_mark: 115 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-session
- lua51Packages.lua-rtoml
- lua51Packages.lualine-nvim
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.luarocks-build-treesitter-parser
- lua51Packages.luarocks-build-treesitter-parser-cpp
- lua51Packages.orgmode
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- lua51Packages.tree-sitter-http
- lua51Packages.tree-sitter-norg
- lua51Packages.tree-sitter-orgmode
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- luaPackages.lua-rtoml (lua52Packages.lua-rtoml)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.luarocks-build-treesitter-parser (lua52Packages.luarocks-build-treesitter-parser)
- luaPackages.luarocks-build-treesitter-parser-cpp (lua52Packages.luarocks-build-treesitter-parser-cpp)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.rest-nvim (lua52Packages.rest-nvim)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- luaPackages.tree-sitter-http (lua52Packages.tree-sitter-http)
- luaPackages.tree-sitter-norg (lua52Packages.tree-sitter-norg)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-session
- lua53Packages.lua-rtoml
- lua53Packages.lualine-nvim
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.luarocks-build-treesitter-parser
- lua53Packages.luarocks-build-treesitter-parser-cpp
- lua53Packages.orgmode
- lua53Packages.rest-nvim
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.sofa
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua53Packages.tree-sitter-http
- lua53Packages.tree-sitter-norg
- lua53Packages.tree-sitter-orgmode
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.lua-resty-openidc
- lua54Packages.lua-resty-session
- lua54Packages.lua-rtoml
- lua54Packages.lualine-nvim
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.luarocks-build-treesitter-parser
- lua54Packages.luarocks-build-treesitter-parser-cpp
- lua54Packages.orgmode
- lua54Packages.rest-nvim
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.sofa
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- lua54Packages.tree-sitter-http
- lua54Packages.tree-sitter-norg
- lua54Packages.tree-sitter-orgmode
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-session
- luajitPackages.lua-rtoml
- luajitPackages.lualine-nvim
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.luarocks-build-treesitter-parser
- luajitPackages.luarocks-build-treesitter-parser-cpp
- luajitPackages.orgmode
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- luajitPackages.tree-sitter-http
- luajitPackages.tree-sitter-norg
- luajitPackages.tree-sitter-orgmode
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rustaceanvim

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- lua51Packages.rocks-dev-nvim
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- lua53Packages.rocks-dev-nvim
- lua54Packages.rocks-dev-nvim

  :white_check_mark: 109 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-session
- lua51Packages.lualine-nvim
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.luarocks-build-treesitter-parser
- lua51Packages.luarocks-build-treesitter-parser-cpp
- lua51Packages.orgmode
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- lua51Packages.tree-sitter-http
- lua51Packages.tree-sitter-norg
- lua51Packages.tree-sitter-orgmode
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.luarocks-build-treesitter-parser (lua52Packages.luarocks-build-treesitter-parser)
- luaPackages.luarocks-build-treesitter-parser-cpp (lua52Packages.luarocks-build-treesitter-parser-cpp)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.rest-nvim (lua52Packages.rest-nvim)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- luaPackages.tree-sitter-http (lua52Packages.tree-sitter-http)
- luaPackages.tree-sitter-norg (lua52Packages.tree-sitter-norg)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-session
- lua53Packages.lualine-nvim
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.luarocks-build-treesitter-parser
- lua53Packages.luarocks-build-treesitter-parser-cpp
- lua53Packages.orgmode
- lua53Packages.rest-nvim
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.sofa
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua53Packages.tree-sitter-http
- lua53Packages.tree-sitter-norg
- lua53Packages.tree-sitter-orgmode
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.lua-resty-openidc
- lua54Packages.lua-resty-session
- lua54Packages.lualine-nvim
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.luarocks-build-treesitter-parser
- lua54Packages.luarocks-build-treesitter-parser-cpp
- lua54Packages.orgmode
- lua54Packages.rest-nvim
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.sofa
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- lua54Packages.tree-sitter-http
- lua54Packages.tree-sitter-norg
- lua54Packages.tree-sitter-orgmode
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-session
- luajitPackages.lualine-nvim
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.luarocks-build-treesitter-parser
- luajitPackages.luarocks-build-treesitter-parser-cpp
- luajitPackages.orgmode
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- luajitPackages.tree-sitter-http
- luajitPackages.tree-sitter-norg
- luajitPackages.tree-sitter-orgmode
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rustaceanvim

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- lua51Packages.rocks-dev-nvim
- luaPackages.rocks-dev-nvim (lua52Packages.rocks-dev-nvim)
- lua53Packages.rocks-dev-nvim
- lua54Packages.rocks-dev-nvim

  :white_check_mark: 109 packages built:

- lua51Packages.fzf-lua
- lua51Packages.grug-far-nvim
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-session
- lua51Packages.lualine-nvim
- lua51Packages.luarocks-build-rust-mlua
- lua51Packages.luarocks-build-treesitter-parser
- lua51Packages.luarocks-build-treesitter-parser-cpp
- lua51Packages.orgmode
- lua51Packages.rest-nvim
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rustaceanvim
- lua51Packages.sofa
- lua51Packages.tiktoken_core
- lua51Packages.toml-edit
- lua51Packages.tree-sitter-http
- lua51Packages.tree-sitter-norg
- lua51Packages.tree-sitter-orgmode
- luaPackages.fzf-lua (lua52Packages.fzf-lua)
- luaPackages.grug-far-nvim (lua52Packages.grug-far-nvim)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-session (lua52Packages.lua-resty-session)
- luaPackages.lualine-nvim (lua52Packages.lualine-nvim)
- luaPackages.luarocks-build-rust-mlua (lua52Packages.luarocks-build-rust-mlua)
- luaPackages.luarocks-build-treesitter-parser (lua52Packages.luarocks-build-treesitter-parser)
- luaPackages.luarocks-build-treesitter-parser-cpp (lua52Packages.luarocks-build-treesitter-parser-cpp)
- luaPackages.orgmode (lua52Packages.orgmode)
- luaPackages.rest-nvim (lua52Packages.rest-nvim)
- luaPackages.rocks-config-nvim (lua52Packages.rocks-config-nvim)
- luaPackages.rocks-git-nvim (lua52Packages.rocks-git-nvim)
- luaPackages.rocks-nvim (lua52Packages.rocks-nvim)
- luaPackages.rustaceanvim (lua52Packages.rustaceanvim)
- luaPackages.sofa (lua52Packages.sofa)
- luaPackages.tiktoken_core (lua52Packages.tiktoken_core)
- luaPackages.toml-edit (lua52Packages.toml-edit)
- luaPackages.tree-sitter-http (lua52Packages.tree-sitter-http)
- luaPackages.tree-sitter-norg (lua52Packages.tree-sitter-norg)
- luaPackages.tree-sitter-orgmode (lua52Packages.tree-sitter-orgmode)
- lua53Packages.fzf-lua
- lua53Packages.grug-far-nvim
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-session
- lua53Packages.lualine-nvim
- lua53Packages.luarocks-build-rust-mlua
- lua53Packages.luarocks-build-treesitter-parser
- lua53Packages.luarocks-build-treesitter-parser-cpp
- lua53Packages.orgmode
- lua53Packages.rest-nvim
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.rustaceanvim
- lua53Packages.sofa
- lua53Packages.tiktoken_core
- lua53Packages.toml-edit
- lua53Packages.tree-sitter-http
- lua53Packages.tree-sitter-norg
- lua53Packages.tree-sitter-orgmode
- lua54Packages.fzf-lua
- lua54Packages.grug-far-nvim
- lua54Packages.lua-resty-openidc
- lua54Packages.lua-resty-session
- lua54Packages.lualine-nvim
- lua54Packages.luarocks-build-rust-mlua
- lua54Packages.luarocks-build-treesitter-parser
- lua54Packages.luarocks-build-treesitter-parser-cpp
- lua54Packages.orgmode
- lua54Packages.rest-nvim
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.rustaceanvim
- lua54Packages.sofa
- lua54Packages.tiktoken_core
- lua54Packages.toml-edit
- lua54Packages.tree-sitter-http
- lua54Packages.tree-sitter-norg
- lua54Packages.tree-sitter-orgmode
- luajitPackages.fzf-lua
- luajitPackages.grug-far-nvim
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-session
- luajitPackages.lualine-nvim
- luajitPackages.luarocks-build-rust-mlua
- luajitPackages.luarocks-build-treesitter-parser
- luajitPackages.luarocks-build-treesitter-parser-cpp
- luajitPackages.orgmode
- luajitPackages.rest-nvim
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rustaceanvim
- luajitPackages.sofa
- luajitPackages.tiktoken_core
- luajitPackages.toml-edit
- luajitPackages.tree-sitter-http
- luajitPackages.tree-sitter-norg
- luajitPackages.tree-sitter-orgmode
- vimPlugins.fzf-lua
- vimPlugins.grug-far-nvim
- vimPlugins.lualine-nvim
- vimPlugins.orgmode
- vimPlugins.rest-nvim
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rustaceanvim

---

Error logs: `x86_64-linux`

luaPackages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...x2qna-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...x2qna-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...jp-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...8s3vnckdshwvzdg6b95ch2dx5l5-lua5.2-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

lua53Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...wc768-lua5.3-penlight-1.14.0-3/share/lua/5.3/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...wc768-lua5.3-penlight-1.14.0-3/share/lua/5.3/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...av-lua5.3-busted-2.2.0-1/share/lua/5.3/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...2kaxay921m2gbm6d3q56v31538l-lua5.3-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

lua54Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...bm82f-lua5.4-penlight-1.14.0-3/share/lua/5.4/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...bm82f-lua5.4-penlight-1.14.0-3/share/lua/5.4/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...hb-lua5.4-busted-2.2.0-1/share/lua/5.4/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...q0p1nl97wjfqfz7wddnchq6fmgq-lua5.4-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

---

Error logs: `aarch64-linux`

luaPackages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...5szh5-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...5szh5-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...aj-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...2d7d5qcmnj9346wc3wdkwb1i1il-lua5.2-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

lua53Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...l7z06-lua5.3-penlight-1.14.0-3/share/lua/5.3/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...l7z06-lua5.3-penlight-1.14.0-3/share/lua/5.3/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...j4-lua5.3-busted-2.2.0-1/share/lua/5.3/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...75cinzl89rhpmp879qf81apm2fj-lua5.3-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

lua54Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...hjn7x-lua5.4-penlight-1.14.0-3/share/lua/5.4/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...hjn7x-lua5.4-penlight-1.14.0-3/share/lua/5.4/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...1f-lua5.4-busted-2.2.0-1/share/lua/5.4/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...l19r4r1wvz69b0dvyv8f67rl0sx-lua5.4-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

---

Error logs: `x86_64-darwin`

lua51Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase</pre>

luaPackages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...6xklf-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...6xklf-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...mh-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...k24srk63qv4cv7qjxgp87brix1f-lua5.2-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

lua53Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...xbsds-lua5.3-penlight-1.14.0-3/share/lua/5.3/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...xbsds-lua5.3-penlight-1.14.0-3/share/lua/5.3/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...70-lua5.3-busted-2.2.0-1/share/lua/5.3/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...plhas1jrmq3gjl1dbg8wydglr2s-lua5.3-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

lua54Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...rmf97-lua5.4-penlight-1.14.0-3/share/lua/5.4/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...rmf97-lua5.4-penlight-1.14.0-3/share/lua/5.4/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...g7-lua5.4-busted-2.2.0-1/share/lua/5.4/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...0x0vh6rzdwbcak13gb7zlimgrcf-lua5.4-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

---

Error logs: `aarch64-darwin`

lua51Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase</pre>

luaPackages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...fa6xs-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...fa6xs-lua5.2-penlight-1.14.0-3/share/lua/5.2/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...pz-lua5.2-busted-2.2.0-1/share/lua/5.2/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...0bbqq7nrxh212cavq2966d7875j-lua5.2-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

lua53Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...b5nri-lua5.3-penlight-1.14.0-3/share/lua/5.3/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...b5nri-lua5.3-penlight-1.14.0-3/share/lua/5.3/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...1m-lua5.3-busted-2.2.0-1/share/lua/5.3/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...ii3l1m77dwnf6im2ddpd2qgfzrh-lua5.3-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>

lua54Packages.rocks-dev-nvim
<pre>structuredAttrs is enabled
Sourcing luarocks-check-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/c9d853k6wzwsf6rd1s4sgh18wq65m8ks-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Running phase: checkPhase
E5113: Error while calling lua chunk: ...gvlvn-lua5.4-penlight-1.14.0-3/share/lua/5.4/pl/path.lua:26: pl.path requires LuaFileSystem
stack traceback:
        [C]: in function 'error'
        ...gvlvn-lua5.4-penlight-1.14.0-3/share/lua/5.4/pl/path.lua:26: in main chunk
        [C]: in function 'require'
        ...i1-lua5.4-busted-2.2.0-1/share/lua/5.4/busted/runner.lua:3: in main chunk
        [C]: in function 'require'
        ...d-2.2.0-1/busted-2.2.0-1-rocks/busted/2.2.0-1/bin/busted:3: in function 'fn'
        ...2pyld5mijzz4vdc4c76kdxd5ln0-lua5.4-nlua-0.3.1-1/bin/nlua:89: in main chunk</pre>
