From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Fri, 27 Dec 2024 18:27:31 +0000
Message-ID: <368017.rc1898660542@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1898284550@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1898284550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898660542
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
> @@ -0,0 +1,268 @@
> [...]
> +      description = ''
> +        Additional packages to add to the OpenGamepadUI environment.
> +      '';
> +    };
> +
> +    fontPackages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      # `fonts.packages` is a list of paths now, filter out which are not packages

Yes, I based the NixOS module on the Steam module:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/steam.nix#L105-L116

Is this comment no longer accurate?
