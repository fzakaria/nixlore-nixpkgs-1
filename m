From: "17steen" <17steen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Wed, 10 Apr 2024 09:04:07 +0000
Message-ID: <302959.rc1559104465@nixpkgs.nixlore.dev>
In-Reply-To: <302959.patch.e792a4370cc0@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.patch.e792a4370cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1559104465
X-GitHub-Login: 17steen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/kernel.nix b/pkgs/by-name/et/ethercat/kernel.nix
> @@ -0,0 +1,175 @@
> [...]
> +  lib,
> +  kernel,
> +  ethercat,
> +}:
> +let
> +  common = callPackage ./common.nix { };
> +
> +  deviceKernelCompatabilities = {

Not sure what device kernel compatiblities means, but i don't see "generic" here, is it implied that that driver is compatible with all kernels?
