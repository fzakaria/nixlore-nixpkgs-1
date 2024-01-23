From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 23 Jan 2024 03:49:12 +0000
Message-ID: <279952.rc1462692708@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.b43bf06bf052@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.b43bf06bf052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1462692708
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -1,279 +1,400 @@
> [...]
> -              "''${!outputLib}/lib" \
> -            --replace \
> -              '$(TOP)/$(_NVVM_BRANCH_)' \
> -              "''${!outputBin}/nvvm" \
> -            --replace \
> -              '$(TOP)/$(_TARGET_DIR_)/include' \
> -              "''${!outputDev}/include"
> +        # TODO(@connorbaker): We should specify the spliced version of backendStdenv and cuda_cudart to use here.

TODO @ConnorBaker
