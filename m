From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: fix tests.*.gpuCheck
Date: Wed, 26 Jun 2024 23:11:58 +0000
Message-ID: <322761.rc1655620968@nixpkgs.nixlore.dev>
In-Reply-To: <322761.patch.07f6955b94b8@nixpkgs.nixlore.dev>
References: <322761@nixpkgs.nixlore.dev> <322761.patch.07f6955b94b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322761#discussion_r1655620968
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/gpu-checks.nix b/pkgs/development/python-modules/torch/gpu-checks.nix
> @@ -13,7 +13,7 @@ let
>        torch,
>        cudaPackages,
>      }:
> -    cudaPackages.writeGpuPythonTest
> +    cudaPackages.writeGpuTestPython

Oh that's a silly one... thanks. Definitely need to have Ofborg at least evaluate these
