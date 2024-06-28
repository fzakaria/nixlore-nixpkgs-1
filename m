From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages: update on 2024-06-24
Date: Fri, 28 Jun 2024 15:17:25 +0000
Message-ID: <322274.rc1658907128@nixpkgs.nixlore.dev>
In-Reply-To: <322274.patch.923003885813@nixpkgs.nixlore.dev>
References: <322274@nixpkgs.nixlore.dev> <322274.patch.923003885813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322274#discussion_r1658907128
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/aliases.nix b/pkgs/development/lua-modules/aliases.nix
> @@ -43,4 +43,5 @@ mapAliases {
>    cyrussasl = throw "cyrussasl was removed because broken and unmaintained "; # added 2023-10-18
>    nlua-nvim = throw "nlua-nvim was removed, use neodev-nvim instead"; # added 2023-12-16
>    nvim-client = throw "nvim-client was removed because it is now part of neovim"; # added 2023-12-17
> +  toml = throw "toml was removed because unused. Feel free to restore"; # added 2024-06-25

suggestion: add a note that toml-edit can also be used
