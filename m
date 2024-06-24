From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] path-of-building: add desktop item
Date: Mon, 24 Jun 2024 09:09:44 +0000
Message-ID: <322089.rc1650648616@nixpkgs.nixlore.dev>
In-Reply-To: <322089.rc1650366135@nixpkgs.nixlore.dev>
References: <322089@nixpkgs.nixlore.dev> <322089.rc1650366135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322089#discussion_r1650648616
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

Ok, I've modified it to extract the icons from the exe file directly, no longer need to download the icon from somewhere else. :)
