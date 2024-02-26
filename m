From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 26 Feb 2024 13:23:44 +0000
Message-ID: <286522.rc1502605865@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1502483328@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1502483328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1502605865
X-GitHub-Login: K900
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

Can someone please be adventurous enough to rewrite the services.xserver module...
