From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kmscon: add package option
Date: Sat, 06 Sep 2025 14:07:37 +0000
Message-ID: <400296.rc2327492462@nixpkgs.nixlore.dev>
In-Reply-To: <400296.patch.d3f06b74b1db@nixpkgs.nixlore.dev>
References: <400296@nixpkgs.nixlore.dev> <400296.patch.d3f06b74b1db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400296#discussion_r2327492462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -27,23 +28,17 @@ in
> [...]
> +      '';
>  
> -      hwRender = mkOption {
> -        description = "Whether to use 3D hardware acceleration to render the console.";
> -        type = types.bool;
> -        default = false;
> -      };
> +      package = mkPackageOption pkgs "kmscon" { };

This adds a package option without actually using it (?).
