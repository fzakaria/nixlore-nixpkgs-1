From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudnn: hash correction and 8.9.6.50 -> 8.9.7.29
Date: Tue, 12 Dec 2023 19:57:20 +0000
Message-ID: <273604.rc1424511077@nixpkgs.nixlore.dev>
In-Reply-To: <273604.patch.51c3e878ec53@nixpkgs.nixlore.dev>
References: <273604@nixpkgs.nixlore.dev> <273604.patch.51c3e878ec53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273604#discussion_r1424511077
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cudnn/releases.nix b/pkgs/development/cuda-modules/cudnn/releases.nix
> @@ -244,18 +244,18 @@
> [...]
> -        version = "8.9.6.50";
> +        version = "8.9.7.29";
>          minCudaVersion = "12.0";
>          maxCudaVersion = "12.2";
> -        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-8.9.6.50_cuda12-archive.tar.xz";
> -        hash = "sha256-FyIlnblSZbs4E0OKWhxuzZed6JrkU2YDkEBC4STTAtU=";
> +        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-8.9.7.29_cuda12-archive.tar.xz";
> +        hash = "sha256-R1MzYlx+QqevPKCy91BqEG4wyTsaoAgc2cE++24h47s=";

```
error: hash mismatch in fixed-output derivation '/nix/store/jmwsjvxn0f0agrczcsa0aa3ya1sjkzb3-cudnn-linux-x86_64-8.9.7.29_cuda12-archive.tar.xz.drv':
         specified: sha256-R1MzYlx+QqevPKCy91BqEG4wyTsaoAgc2cE++24h47s=
            got:    sha256-WhqT/suLkZkUqPrS9n4Cwey58vhlOZNJ1zVftcjznJc=
