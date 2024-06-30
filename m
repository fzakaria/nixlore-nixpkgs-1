From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5-pinyin-{minecraft,moegirl,zhwiki}: init
Date: Sun, 30 Jun 2024 15:21:07 +0000
Message-ID: <321149.rc1660201268@nixpkgs.nixlore.dev>
In-Reply-To: <321149.patch.df628c5b017d@nixpkgs.nixlore.dev>
References: <321149@nixpkgs.nixlore.dev> <321149.patch.df628c5b017d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321149#discussion_r1660201268
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-pinyin-zhwiki/package.nix b/pkgs/by-name/fc/fcitx5-pinyin-zhwiki/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  lib,
> +  fetchurl,
> +  stdenvNoCC,
> +}:
> +let
> +  date = "20240509";

put date inside and reference with `finalAttrs`, so others can override it.
