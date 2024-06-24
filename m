From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] path-of-building: add desktop item
Date: Mon, 24 Jun 2024 05:52:52 +0000
Message-ID: <322089.rc1650383493@nixpkgs.nixlore.dev>
In-Reply-To: <322089.rc1650366135@nixpkgs.nixlore.dev>
References: <322089@nixpkgs.nixlore.dev> <322089.rc1650366135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322089#discussion_r1650383493
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/path-of-building/default.nix b/pkgs/games/path-of-building/default.nix
> @@ -59,6 +85,31 @@ stdenv.mkDerivation {
> [...]
> +      desktopName = "Path of Building";
> +      comment = "Offline build planner for Path of Exile";
> +      exec = "pobfrontend %U";
> +      terminal = false;
> +      type = "Application";
> +      icon = fetchurl {
> +        name = "PathOfBuilding-logo.png";
> +        url = "https://avatars.githubusercontent.com/u/60926656?s=200&v=4";

I was unable to find an icon within the pob repo (I think it's embedded within the .exe), the closest I managed to find was the favicon within the repo for the website: https://raw.githubusercontent.com/PathOfBuildingCommunity/pathofbuildingcommunity.github.io/master/favicon.ico
