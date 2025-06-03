From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Tue, 03 Jun 2025 08:22:56 +0000
Message-ID: <413463.rc2123108003@nixpkgs.nixlore.dev>
In-Reply-To: <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2123108003
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -844,6 +849,16 @@ in
>                  '';
>                };
>  
> +              flake = lib.mkOption {
> +                type = lib.types.nullOr lib.types.str;
> +                default = null;
> +                example = "github:NixOS/nixpkgs/master";

possibly a poor example as it isn't a NixOS configuration. I'm not sure what's a good neutral example though.
