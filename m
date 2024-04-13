From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prepend `vimplugin` to neovim plugins name based on lua
Date: Sat, 13 Apr 2024 23:22:34 +0000
Message-ID: <303200.rc1564313839@nixpkgs.nixlore.dev>
In-Reply-To: <303200.rc1560539423@nixpkgs.nixlore.dev>
References: <303200@nixpkgs.nixlore.dev> <303200.rc1560539423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303200#discussion_r1564313839
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
> @@ -27,8 +26,7 @@ rec {
>      }@attrs:
>      let
>        drv = stdenv.mkDerivation (attrs // {
> -        name = namePrefix + name;

Looks good to me.
