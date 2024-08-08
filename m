From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2024-08-07
Date: Thu, 08 Aug 2024 13:41:40 +0000
Message-ID: <333087.c2275865551@nixpkgs.nixlore.dev>
In-Reply-To: <333087@nixpkgs.nixlore.dev>
References: <333087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333087#issuecomment-2275865551
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After that fix it fails to compile the parser. `luarocks-build-treesitter-parser` 5.0 uses `tree-sitter-cli` (`tree-sitter build`) to build parsers. You could try rolling back the `luarocks-build-treesitter-parser` update for now. This needs to be fixed upstream in tree-sitter-norg.
> 
>     *

Ok I see, thanks for the explanation.
However, something else than the package itself must have changed, because it was not touched by this PR...
