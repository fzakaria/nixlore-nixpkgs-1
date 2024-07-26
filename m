From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia-container-toolkit: do not shadow docker executable
Date: Fri, 26 Jul 2024 16:38:31 +0000
Message-ID: <330197.rc1693333952@nixpkgs.nixlore.dev>
In-Reply-To: <330197.rc1693267122@nixpkgs.nixlore.dev>
References: <330197@nixpkgs.nixlore.dev> <330197.rc1693267122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330197#discussion_r1693333952
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -56,6 +56,12 @@ buildGoModule rec {
> [...]
>    ];
>  
> +  subPackages = [
> +    "cmd/nvidia-ctk"
> +    "cmd/nvidia-container-runtime"
> +    "cmd/nvidia-container-runtime-hook"
> +  ];
> +

Marking this PR as draft until I have double checked everything I want.
