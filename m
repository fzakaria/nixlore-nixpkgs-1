From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.nccl-tests: 2.13.6 -> 2.13.8
Date: Thu, 09 Nov 2023 15:25:18 +0000
Message-ID: <266078.rc1388168568@nixpkgs.nixlore.dev>
In-Reply-To: <266078.rc1385587972@nixpkgs.nixlore.dev>
References: <266078@nixpkgs.nixlore.dev> <266078.rc1385587972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266078#discussion_r1388168568
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/tests.nix b/pkgs/development/libraries/science/math/nccl/tests.nix
> @@ -46,12 +54,18 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
>      cp -r build/* $out/bin/
>    '';
>  
> +  # Run the update script with: `nix-shell maintainers/scripts/update.nix --argstr package cudaPackages.nccl-tests`

My bad, that was just for myself! Removed in latest.
