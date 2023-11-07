From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.nccl-tests: 2.13.6 -> 2.13.8
Date: Tue, 07 Nov 2023 21:08:22 +0000
Message-ID: <266078.rc1385587972@nixpkgs.nixlore.dev>
In-Reply-To: <266078.patch.2ed23419b6ac@nixpkgs.nixlore.dev>
References: <266078@nixpkgs.nixlore.dev> <266078.patch.2ed23419b6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266078#discussion_r1385587972
X-GitHub-Login: jmillerpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/tests.nix b/pkgs/development/libraries/science/math/nccl/tests.nix
> @@ -46,12 +54,18 @@ cudaPackages.backendStdenv.mkDerivation (finalAttrs: {
>      cp -r build/* $out/bin/
>    '';
>  
> +  # Run the update script with: `nix-shell maintainers/scripts/update.nix --argstr package cudaPackages.nccl-tests`

Is this documentation for yourself or intentional in the PR?  A quick search for it shows documentation in `doc/stdenv`.
