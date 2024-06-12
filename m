From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] rename packages to fit package naming conventions
Date: Wed, 12 Jun 2024 13:47:29 +0000
Message-ID: <319219.rc1636498435@nixpkgs.nixlore.dev>
In-Reply-To: <319219.patch.5fea4e87f567@nixpkgs.nixlore.dev>
References: <319219@nixpkgs.nixlore.dev> <319219.patch.5fea4e87f567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319219#discussion_r1636498435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
> @@ -13,23 +13,23 @@
> [...]
>    nativeBuildInputs = [ dos2unix makeWrapper copyDesktopItems ];
>  
>    desktopItems = [
>      (makeDesktopItem {
> -      name = pname;
> -      desktopName = pname;
> +      name = finalAttrs.pname;
> +      desktopName = finalAttrs.pname;

This is most likely wrong, the desktop name should most likely stay capialized.
