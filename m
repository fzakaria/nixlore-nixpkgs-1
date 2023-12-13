From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cudnn: hash correction and 8.9.6.50 -> 8.9.7.29
Date: Wed, 13 Dec 2023 23:15:37 +0000
Message-ID: <273604.rc1425980780@nixpkgs.nixlore.dev>
In-Reply-To: <273604.rc1424511077@nixpkgs.nixlore.dev>
References: <273604@nixpkgs.nixlore.dev> <273604.rc1424511077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273604#discussion_r1425980780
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

It's a pretty big download (800MB +).... who knows...
