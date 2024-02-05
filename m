From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:42:57 +0000
Message-ID: <286522.rc1478728681@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478637952@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478637952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478728681
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
> @@ -0,0 +1,263 @@
> [...]
> +
> +      enableQt5Integration = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = lib.mdDoc "Enable Qt 5 integration (theming, etc). Disable for a pure Qt 6 system.";
> +      };
> +
> +      notoPackage = mkPackageOptionMD pkgs "Noto fonts" {

Added a little note, not really sure we even want this option now that I look at it.
