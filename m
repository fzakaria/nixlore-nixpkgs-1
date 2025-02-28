From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: 4.9.0 -> 4.11.0
Date: Fri, 28 Feb 2025 07:38:08 +0000
Message-ID: <374246.rc1974944929@nixpkgs.nixlore.dev>
In-Reply-To: <374246.patch.a20a850011be@nixpkgs.nixlore.dev>
References: <374246@nixpkgs.nixlore.dev> <374246.patch.a20a850011be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374246#discussion_r1974944929
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -44,7 +44,7 @@
>  , enableCublas ? enableCuda
>  , enableCudnn ? false # NOTE: CUDNN has a large impact on closure size so we disable it by default
>  , enableCufft ? enableCuda
> -, cudaPackages ? {}
> +, cudaPackages ? cudaPackages

What is the idea behind this construction?
