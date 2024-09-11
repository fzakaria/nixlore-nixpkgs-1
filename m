From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-09-11
Date: Wed, 11 Sep 2024 17:24:55 +0000
Message-ID: <341146.c2344270534@nixpkgs.nixlore.dev>
In-Reply-To: <341146@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146#issuecomment-2344270534
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like plenary.nvim has some regressions. Anyway, I will look at it more closely tomorrow and will try to report to upstream. For now, just revert the update for plenary.nvim.

Also, @teto, is there any particular reason why plenary.nvim is not used from `luaPackages` and instead it is packaged as a regular vim plugin?

https://github.com/NixOS/nixpkgs/blob/c31310245435eb2bbd15b6f5e0ea4ee52d2b16a7/pkgs/applications/editors/vim/plugins/overrides.nix#L1452
https://github.com/NixOS/nixpkgs/blob/c31310245435eb2bbd15b6f5e0ea4ee52d2b16a7/pkgs/development/lua-modules/generated-packages.nix#L2861
