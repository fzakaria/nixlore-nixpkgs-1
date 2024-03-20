From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 18:32:12 +0000
Message-ID: <279952.rc1532601374@nixpkgs.nixlore.dev>
In-Reply-To: <279952.rc1531924900@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.rc1531924900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1532601374
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -195,14 +193,21 @@ backendStdenv.mkDerivation (
>        # Check e.g. with `patchelf --print-rpath path/to/my/binary
>        autoAddDriverRunpath
>        markForCudatoolkitRootHook
> +      # To create fat outputs from each component and find a version of `lndir` built for the host platform.
> +      lndir

I'm not opposed to doing that but I'm a bit swamped at the moment -- I did update the PR to include a link to that issue to track it so it doesn't get lost.
