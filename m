From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] common-updater-scripts: add allowedVersions parameter
Date: Wed, 26 Jun 2024 13:47:44 +0000
Message-ID: <322284.rc1654886170@nixpkgs.nixlore.dev>
In-Reply-To: <322284.patch.624fdb2662c7@nixpkgs.nixlore.dev>
References: <322284@nixpkgs.nixlore.dev> <322284.patch.624fdb2662c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322284#discussion_r1654886170
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/default.nix b/pkgs/games/minetest/default.nix
> @@ -130,7 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    passthru.updateScript = gitUpdater {
> -    ignoredVersions = "^[^.]+$|.*-android$";
> +    allowedVersions = "\\.";

How is this resolved?
It is an implicit intersection?
