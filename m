From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Fri, 05 Dec 2025 05:37:12 +0000
Message-ID: <423867.rc2591462227@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2591462227
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,685 @@
> [...]
> +            Path to file containing the SMTP password.
> +          '';
> +        };
> +      };
> +
> +      package = lib.mkPackageOption pkgs "dawarich" { };
> +
> +      extraConfig = lib.mkOption {

Is `environment` better? `extraConfig` is usually used for string typed options.
