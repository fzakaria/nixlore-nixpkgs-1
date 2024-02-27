From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 27 Feb 2024 09:17:30 +0000
Message-ID: <286522.rc1503896747@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1502483328@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1502483328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1503896747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -1,82 +1,37 @@
> [...]
> +{
> +  lib,
> +  callPackage,
> +  runCommand,
> +  qtwayland,
> +  wrapQtAppsHook,
> +  unwrapped ? callPackage ./unwrapped.nix {},
> +  withWayland ? false,

👀  sneakpeek https://c3d2.social/@sandro/112000600811040803

see you in the next PR
