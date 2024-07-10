From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envision: Add udev rules
Date: Wed, 10 Jul 2024 14:50:52 +0000
Message-ID: <325697.rc1672440603@nixpkgs.nixlore.dev>
In-Reply-To: <325697.rc1672371319@nixpkgs.nixlore.dev>
References: <325697@nixpkgs.nixlore.dev> <325697.rc1672371319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325697#discussion_r1672440603
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/envision.nix b/nixos/modules/programs/envision.nix
> @@ -19,6 +19,12 @@ in
> [...]
>          default = true;
>        };
> +
> +      otherPackages = {
> +        xr-hardware = lib.mkPackageOption pkgs "xr-hardware" {};
> +
> +        android-udev-rules = lib.mkPackageOption pkgs "android-udev-rules" {};
> +      };

Fair enough. I'll make it non-configurable.
