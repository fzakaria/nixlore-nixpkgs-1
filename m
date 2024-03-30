From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.saxpy: use pkgs.autoAddDriverRunpath
Date: Sat, 30 Mar 2024 19:42:02 +0000
Message-ID: <300296.rc1545484888@nixpkgs.nixlore.dev>
In-Reply-To: <300296.patch.268a025ac2a3@nixpkgs.nixlore.dev>
References: <300296@nixpkgs.nixlore.dev> <300296.patch.268a025ac2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300296#discussion_r1545484888
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/saxpy/default.nix b/pkgs/development/cuda-modules/saxpy/default.nix
> @@ -2,10 +2,10 @@
>    cmake,
>    cudaPackages,
>    lib,
> +  autoAddDriverRunpath,

nit: let's keep these arguments alphabetical
