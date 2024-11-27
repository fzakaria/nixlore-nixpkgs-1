From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.{spacevim,SpaceVim}: point to spacevim; spacevim: 1.8.0 -> 2.3.0
Date: Wed, 27 Nov 2024 20:33:38 +0000
Message-ID: <359304.rc1861218176@nixpkgs.nixlore.dev>
In-Reply-To: <359304.rc1860971128@nixpkgs.nixlore.dev>
References: <359304@nixpkgs.nixlore.dev> <359304.rc1860971128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359304#discussion_r1861218176
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -45,6 +45,8 @@ mapAliases (with prev; {
>    coffeeScript        = vim-coffee-script; # backwards compat, added 2014-10-18
>    Solarized           = vim-colors-solarized;
>    solarized           = vim-colors-solarized;
> +  spacevim            = throw "this distribution was unmaintained for the last 6 years, please use top-level 'spacevim'"; # added 2024-11-27
> +  SpaceVim            = throw "this distribution didn't work properly in vimPlugins, please use top-level 'spacevim' instead"; # added 2024-11-27

Yes, top-level one now works

![image](https://github.com/user-attachments/assets/ca8adff1-99d6-4daf-84ef-dca688c6febf)
