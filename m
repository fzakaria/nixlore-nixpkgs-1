From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: add example for option sddm.theme
Date: Thu, 11 Sep 2025 14:09:03 +0000
Message-ID: <418223.rc2341060645@nixpkgs.nixlore.dev>
In-Reply-To: <418223.patch.692c64c10cb1@nixpkgs.nixlore.dev>
References: <418223@nixpkgs.nixlore.dev> <418223.patch.692c64c10cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418223#discussion_r2341060645
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
> @@ -259,6 +259,7 @@ in
>        theme = mkOption {
>          type = types.str;
>          default = "";
> +        example = lib.literalExpression "\"\${pkgs.where_is_my_sddm_theme}/share/sddm/themes/where_is_my_sddm_theme_qt5\"";

I'd prefer using a functional example here, i.e., a real theme package and path instead of a pseudo example.
