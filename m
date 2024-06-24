From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] path-of-building: add desktop item
Date: Mon, 24 Jun 2024 13:39:25 +0000
Message-ID: <322089.rc1651054874@nixpkgs.nixlore.dev>
In-Reply-To: <322089.patch.30436ac0d7d4@nixpkgs.nixlore.dev>
References: <322089@nixpkgs.nixlore.dev> <322089.patch.30436ac0d7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322089#discussion_r1651054874
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/path-of-building/default.nix b/pkgs/games/path-of-building/default.nix
> @@ -59,6 +97,27 @@ stdenv.mkDerivation {
>      )
>    '';
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "Path of Building";

The name should probably be `path-of-building` or `pobfrontend` or something without spaces.
