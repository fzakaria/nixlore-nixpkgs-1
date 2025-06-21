From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: remove with lib usage
Date: Sat, 21 Jun 2025 03:32:59 +0000
Message-ID: <413393.rc2159848952@nixpkgs.nixlore.dev>
In-Reply-To: <413393.patch.b6088b0d8e13@nixpkgs.nixlore.dev>
References: <413393@nixpkgs.nixlore.dev> <413393.patch.b6088b0d8e13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413393#discussion_r2159848952
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -4,10 +4,12 @@
>    pkgs,
>    ...
>  }:
> -
> -with lib;
> -
>  let
> +  inherit (lib)

I did use inherit ... because if i change mkIf and mkMerge with lib. prefix a lot of lines are touched by the nixfmt tool ...
