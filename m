From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: use named CUDA versions and CUDA version utilities
Date: Sun, 11 May 2025 17:06:09 +0000
Message-ID: <405664.rc2083574734@nixpkgs.nixlore.dev>
In-Reply-To: <405664.patch.bf766a2d972d@nixpkgs.nixlore.dev>
References: <405664@nixpkgs.nixlore.dev> <405664.patch.bf766a2d972d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405664#discussion_r2083574734
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -149,7 +149,7 @@ let
>    ];
>  
>    cudatoolkitDevMerged = symlinkJoin {
> -    name = "cuda-${cudaPackages.cudaVersion}-dev-merged";
> +    name = "cuda-${cudaPackages.cudaMajorMinorVersion}-dev-merged";

I understand the `cudaOlder` part, but what is the motivation for stripping the version strings?
