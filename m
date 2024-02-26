From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 26 Feb 2024 13:01:41 +0000
Message-ID: <286522.rc1502578117@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1502483328@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1502483328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1502578117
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

Does this mean we can drop https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix#L227 ?
