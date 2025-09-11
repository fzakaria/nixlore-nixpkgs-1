From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: add example for option sddm.theme
Date: Thu, 11 Sep 2025 14:50:37 +0000
Message-ID: <418223.rc2341253172@nixpkgs.nixlore.dev>
In-Reply-To: <418223.rc2341060645@nixpkgs.nixlore.dev>
References: <418223@nixpkgs.nixlore.dev> <418223.rc2341060645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418223#discussion_r2341253172
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
> @@ -259,6 +259,7 @@ in
>        theme = mkOption {
>          type = types.str;
>          default = "";
> +        example = lib.literalExpression "\"\${pkgs.where_is_my_sddm_theme}/share/sddm/themes/where_is_my_sddm_theme_qt5\"";

it's now fixed (and this time i checked that it builds). idk how i was so blind.
