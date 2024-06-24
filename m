From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] path-of-building: add desktop item
Date: Mon, 24 Jun 2024 14:42:00 +0000
Message-ID: <322089.rc1651161078@nixpkgs.nixlore.dev>
In-Reply-To: <322089.rc1651054874@nixpkgs.nixlore.dev>
References: <322089@nixpkgs.nixlore.dev> <322089.rc1651054874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322089#discussion_r1651161078
X-GitHub-Login: iynaix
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

Ok, done.
