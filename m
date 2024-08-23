From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tree-sitter-norg: update + unbreak on darwin
Date: Fri, 23 Aug 2024 05:46:04 +0000
Message-ID: <336645.c2306336123@nixpkgs.nixlore.dev>
In-Reply-To: <336645@nixpkgs.nixlore.dev>
References: <336645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336645#issuecomment-2306336123
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 336645` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- luaPackages.tree-sitter-norg (lua52Packages.tree-sitter-norg)
- lua53Packages.tree-sitter-norg
- lua54Packages.tree-sitter-norg

  7 packages built:

- lua51Packages.luarocks-build-treesitter-parser-cpp
- lua51Packages.tree-sitter-norg
- luaPackages.luarocks-build-treesitter-parser-cpp (lua52Packages.luarocks-build-treesitter-parser-cpp)
- lua53Packages.luarocks-build-treesitter-parser-cpp
- lua54Packages.luarocks-build-treesitter-parser-cpp
- luajitPackages.luarocks-build-treesitter-parser-cpp
- luajitPackages.tree-sitter-norg
