From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php81Packages.phpspy: 0.6.0 -> 0.7.0
Date: Mon, 15 Jul 2024 18:37:15 +0000
Message-ID: <326419.rc1678243350@nixpkgs.nixlore.dev>
In-Reply-To: <326419.rc1678239669@nixpkgs.nixlore.dev>
References: <326419@nixpkgs.nixlore.dev> <326419.rc1678239669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326419#discussion_r1678243350
X-GitHub-Login: drupol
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

I submitted the patch upstream, this is the reason why I use it here too. I would have used `substituteInPlace` if there hasn't been any patch for sure.
