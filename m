From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPlugins.nlua-nvim: deprecate in favor of neodev.nvim
Date: Sat, 16 Dec 2023 16:58:57 +0000
Message-ID: <274757.rc1428861370@nixpkgs.nixlore.dev>
In-Reply-To: <274757.patch.e6ad0c394a07@nixpkgs.nixlore.dev>
References: <274757@nixpkgs.nixlore.dev> <274757.patch.e6ad0c394a07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274757#discussion_r1428861370
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/aliases.nix b/pkgs/development/lua-modules/aliases.nix
> @@ -41,4 +41,5 @@ in
>  mapAliases {
>    lpty = throw "lpy was removed because broken and unmaintained "; # added 2023-10-14
>    cyrussasl = throw "cyrussasl was removed because broken and unmaintained "; # added 2023-10-18
> +  nlua-nvim = throw "nlua-nvim is deprecated, use neodev-nvim instead"; # added 2023-12-16

```suggestion
  nlua-nvim = throw "nlua-nvim was removed, use neodev-nvim instead"; # added 2023-12-16
```
