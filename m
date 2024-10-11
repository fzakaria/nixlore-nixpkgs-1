From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] catboost: 1.2.5 -> 1.2.7
Date: Fri, 11 Oct 2024 15:06:39 +0000
Message-ID: <347888.rc1797091787@nixpkgs.nixlore.dev>
In-Reply-To: <347888.rc1797029609@nixpkgs.nixlore.dev>
References: <347888@nixpkgs.nixlore.dev> <347888.rc1797029609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347888#discussion_r1797091787
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19076,10 +19076,10 @@ with pkgs;
> [...]
> -  catboost = callPackage ../development/libraries/catboost {
> -    # https://github.com/catboost/catboost/issues/2540
> -    cudaPackages = cudaPackages_11;
> -  };
> +  # catboost = callPackage ../development/libraries/catboost {
> +  #   # https://github.com/catboost/catboost/issues/2540
> +  #   cudaPackages = cudaPackages_11;
> +  # };

I was testing if it was possible to remove it. But unfortunately no, we have to pin cuda to version 11.
