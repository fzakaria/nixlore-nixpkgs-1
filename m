From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: simplify code
Date: Fri, 07 Feb 2025 05:49:00 +0000
Message-ID: <379797.c2642001644@nixpkgs.nixlore.dev>
In-Reply-To: <379797@nixpkgs.nixlore.dev>
References: <379797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379797#issuecomment-2642001644
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No new regressions

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --package neovim.tests --package gnvim --package spacevim --package neovide --package lunarvim --package nvimpager --package neovim-remote --package vim-startuptime --package neovim-qt`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lunarvim

  :white_check_mark: 43 packages built:

- gnvim
- neovide
- neovim-qt
- neovim-remote
- neovim-remote.dist (neovim-remote.dist.dist)
- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_require_transitive_deps
- neovim.tests.checkAliases
- neovim.tests.checkForTags
- neovim.tests.checkForTagsLuaPackages
- neovim.tests.checkHelpLuaPackages
- neovim.tests.corePlugins
- neovim.tests.failed_check
- neovim.tests.force-nowrap
- neovim.tests.nmt
- neovim.tests.nvim-with-luasnip
- neovim.tests.nvimDontWrap
- neovim.tests.nvimShouldntWrap
- neovim.tests.nvimWithLuaPackages
- neovim.tests.nvim_autowrap
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config
- nvimpager
- spacevim
- vim-startuptime

---
### `aarch64-linux`

  :x: 1 package failed to build:

- lunarvim

  :white_check_mark: 43 packages built:

- gnvim
- neovide
- neovim-qt
- neovim-remote
- neovim-remote.dist (neovim-remote.dist.dist)
- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_require_transitive_deps
- neovim.tests.checkAliases
- neovim.tests.checkForTags
- neovim.tests.checkForTagsLuaPackages
- neovim.tests.checkHelpLuaPackages
- neovim.tests.corePlugins
- neovim.tests.failed_check
- neovim.tests.force-nowrap
- neovim.tests.nmt
- neovim.tests.nvim-with-luasnip
- neovim.tests.nvimDontWrap
- neovim.tests.nvimShouldntWrap
- neovim.tests.nvimWithLuaPackages
- neovim.tests.nvim_autowrap
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config
- nvimpager
- spacevim
- vim-startuptime

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- lunarvim

  :white_check_mark: 43 packages built:

- gnvim
- neovide
- neovim-qt
- neovim-remote
- neovim-remote.dist (neovim-remote.dist.dist)
- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_require_transitive_deps
- neovim.tests.checkAliases
- neovim.tests.checkForTags
- neovim.tests.checkForTagsLuaPackages
- neovim.tests.checkHelpLuaPackages
- neovim.tests.corePlugins
- neovim.tests.failed_check
- neovim.tests.force-nowrap
- neovim.tests.nmt
- neovim.tests.nvim-with-luasnip
- neovim.tests.nvimDontWrap
- neovim.tests.nvimShouldntWrap
- neovim.tests.nvimWithLuaPackages
- neovim.tests.nvim_autowrap
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config
- nvimpager
- spacevim
- vim-startuptime

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- lunarvim

  :white_check_mark: 43 packages built:

- gnvim
- neovide
- neovim-qt
- neovim-remote
- neovim-remote.dist (neovim-remote.dist.dist)
- neovim.tests.autoconfigure
- neovim.tests.autowrap_runtime_deps
- neovim.tests.can_require_transitive_deps
- neovim.tests.checkAliases
- neovim.tests.checkForTags
- neovim.tests.checkForTagsLuaPackages
- neovim.tests.checkHelpLuaPackages
- neovim.tests.corePlugins
- neovim.tests.failed_check
- neovim.tests.force-nowrap
- neovim.tests.nmt
- neovim.tests.nvim-with-luasnip
- neovim.tests.nvimDontWrap
- neovim.tests.nvimShouldntWrap
- neovim.tests.nvimWithLuaPackages
- neovim.tests.nvim_autowrap
- neovim.tests.nvim_singlelines
- neovim.tests.nvim_via_override
- neovim.tests.nvim_via_override-test
- neovim.tests.nvim_with_aliases
- neovim.tests.nvim_with_autoconfigure
- neovim.tests.nvim_with_ftplugin
- neovim.tests.nvim_with_gitsigns_plugin
- neovim.tests.nvim_with_lua_packages
- neovim.tests.nvim_with_opt_plugin
- neovim.tests.nvim_with_plug
- neovim.tests.nvim_with_plugins
- neovim.tests.nvim_with_runtimeDeps
- neovim.tests.passthruInitRc
- neovim.tests.run_nvim_with_ftplugin
- neovim.tests.run_nvim_with_opt_plugin
- neovim.tests.run_nvim_with_plug
- neovim.tests.singlelinesconfig
- neovim.tests.test_nvim_with_remote_plugin
- neovim.tests.vim_empty_config
- nvimpager
- spacevim
- vim-startuptime
