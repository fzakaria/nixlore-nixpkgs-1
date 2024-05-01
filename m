From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNeovimPlugin: apply luarocks -> plugin conversion to dependencies
Date: Wed, 01 May 2024 13:15:32 +0000
Message-ID: <303927.c2088446946@nixpkgs.nixlore.dev>
In-Reply-To: <303927@nixpkgs.nixlore.dev>
References: <303927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303927#issuecomment-2088446946
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what nix-build command can trigger the issue ?

I've encountered this issue when attempting to package [orgmode](https://luarocks.org/modules/kristijanhusak/orgmode), which depends on [tree-sitter-orgmode](https://luarocks.org/modules/kristijanhusak/tree-sitter-orgmode), which has [luarocks-build-treesitter-parser](https://luarocks.org/modules/neorocks/luarocks-build-treesitter-parser) as a build dependency.
