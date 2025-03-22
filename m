From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages_12: 12.4 -> 12.8
Date: Sat, 22 Mar 2025 10:15:34 +0000
Message-ID: <390885.rc2008740298@nixpkgs.nixlore.dev>
In-Reply-To: <390885.patch.9cf78b87eafe@nixpkgs.nixlore.dev>
References: <390885@nixpkgs.nixlore.dev> <390885.patch.9cf78b87eafe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390885#discussion_r2008740298
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/gpus.nix b/pkgs/development/cuda-modules/gpus.nix
> @@ -193,33 +196,35 @@
> [...]
> +      archName = "Blackwell";
> +      computeCapability = "10.1a";
> +      isJetson = false;
> +      minCudaVersion = "12.8";
> +      dontDefaultAfter = null;
> +      maxCudaVersion = null;
> +    }
> +  */

Will this be completely removed, or simply left as is?
