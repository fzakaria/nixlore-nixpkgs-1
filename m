From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: refactor
Date: Wed, 23 Jul 2025 20:57:08 +0000
Message-ID: <391600.rc2226674133@nixpkgs.nixlore.dev>
In-Reply-To: <391600.patch.fe1c5412479a@nixpkgs.nixlore.dev>
References: <391600@nixpkgs.nixlore.dev> <391600.patch.fe1c5412479a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391600#discussion_r2226674133
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -1,385 +1,237 @@
> [...]
> +      type = types.float;
> +      default = 0.03;
> +      description = "Amount of opacity decrease per fade-out step.";
>      };
>  
>      fadeExclude = mkOption {
>        type = types.listOf types.str;
> -      default = [ ];

Why did you remove the documentation?
