From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php81Packages.phpspy: 0.6.0 -> 0.7.0
Date: Mon, 15 Jul 2024 18:33:38 +0000
Message-ID: <326419.rc1678239669@nixpkgs.nixlore.dev>
In-Reply-To: <326419.patch.c05e2a7e78c9@nixpkgs.nixlore.dev>
References: <326419@nixpkgs.nixlore.dev> <326419.patch.c05e2a7e78c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326419#discussion_r1678239669
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phpspy/default.nix b/pkgs/development/php-packages/phpspy/default.nix
> @@ -12,16 +13,23 @@
> [...]
>      repo = "phpspy";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-iQOeZLHRc5yUgXc6xz52t/6oc07eZfH5ZgzSdJBcaak=";
> +    hash = "sha256-QphoDdnSFPVRvEro0WDUC/yRsOf4I5p5BpHq32olqJI=";
>      fetchSubmodules = true;
>    };
>  
> +  patches = [

Wouldn't this be better off using a `substituteInPlace` in `postPatch` ?
