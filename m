From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: fix hashes
Date: Sat, 10 Aug 2024 21:49:23 +0000
Message-ID: <333779.c2282285355@nixpkgs.nixlore.dev>
In-Reply-To: <333779@nixpkgs.nixlore.dev>
References: <333779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333779#issuecomment-2282285355
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333779` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- lua52Packages.neotest
- lua52Packages.nfd
- lua53Packages.neotest
- lua53Packages.nfd
- lua54Packages.lua-lsp
- lua54Packages.neotest
- lua54Packages.nfd
- luajitPackages.neotest

  1 package failed to build:

- lua51Packages.neotest

  103 packages built:

- lua51Packages.argparse
- lua51Packages.busted
- lua51Packages.cyan
- lua51Packages.dkjson
- lua51Packages.fzy
- lua51Packages.haskell-tools-nvim
- lua51Packages.llscheck
- lua51Packages.lua-lsp
- lua51Packages.luacheck
- lua51Packages.luaprompt
- lua51Packages.lz-n
- lua51Packages.moonscript
- lua51Packages.nfd
- lua51Packages.rocks-config-nvim
- lua51Packages.rocks-dev-nvim
- lua51Packages.rocks-git-nvim
- lua51Packages.rocks-nvim
- lua51Packages.rustaceanvim
- lua51Packages.teal-language-server
- lua51Packages.tl
- lua51Packages.vusted
- lua52Packages.argparse
- lua52Packages.busted
- lua52Packages.cyan
- lua52Packages.dkjson
- lua52Packages.fzy
- lua52Packages.llscheck
- lua52Packages.lua-lsp
- lua52Packages.luacheck
- lua52Packages.luaprompt
- lua52Packages.moonscript
- lua52Packages.rocks-config-nvim
- lua52Packages.rocks-dev-nvim
- lua52Packages.rocks-git-nvim
- lua52Packages.rocks-nvim
- lua52Packages.teal-language-server
- lua52Packages.tl
- lua52Packages.vusted
- lua53Packages.argparse
- lua53Packages.busted
- lua53Packages.cyan
- lua53Packages.dkjson
- lua53Packages.fzy
- lua53Packages.llscheck
- lua53Packages.lua-lsp
- lua53Packages.luacheck
- lua53Packages.luaprompt
- lua53Packages.moonscript
- lua53Packages.rocks-config-nvim
- lua53Packages.rocks-dev-nvim
- lua53Packages.rocks-git-nvim
- lua53Packages.rocks-nvim
- lua53Packages.teal-language-server
- lua53Packages.tl
- lua53Packages.vusted
- lua54Packages.argparse
- lua54Packages.busted
- lua54Packages.cyan
- lua54Packages.dkjson
- lua54Packages.fzy
- lua54Packages.llscheck
- lua54Packages.luacheck
- lua54Packages.luaprompt
- lua54Packages.moonscript
- lua54Packages.rocks-config-nvim
- lua54Packages.rocks-dev-nvim
- lua54Packages.rocks-git-nvim
- lua54Packages.rocks-nvim
- lua54Packages.teal-language-server
- lua54Packages.tl
- lua54Packages.vusted
- luajitPackages.argparse
- luajitPackages.busted
- luajitPackages.cyan
- luajitPackages.dkjson
- luajitPackages.fzy
- luajitPackages.haskell-tools-nvim
- luajitPackages.llscheck
- luajitPackages.lua-lsp
- luajitPackages.luacheck
- luajitPackages.luaprompt
- luajitPackages.lz-n
- luajitPackages.moonscript
- luajitPackages.nfd
- luajitPackages.rocks-config-nvim
- luajitPackages.rocks-dev-nvim
- luajitPackages.rocks-git-nvim
- luajitPackages.rocks-nvim
- luajitPackages.rustaceanvim
- luajitPackages.teal-language-server
- luajitPackages.tl
- luajitPackages.vusted
- mpvScripts.mpv-webm
- nelua
- nvimpager
- rehex
- vimPlugins.haskell-tools-nvim
- vimPlugins.lz-n
- vimPlugins.neotest
- vimPlugins.nvim-teal-maker
- vimPlugins.rocks-config-nvim
- vimPlugins.rocks-nvim
- vimPlugins.rustaceanvim
