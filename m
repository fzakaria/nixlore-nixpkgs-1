From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: 2.2.3-unstable-2024-02-12 -> 2.2.3
Date: Mon, 26 Feb 2024 02:59:05 +0000
Message-ID: <291402.rc1501994526@nixpkgs.nixlore.dev>
In-Reply-To: <291402.rc1501993460@nixpkgs.nixlore.dev>
References: <291402@nixpkgs.nixlore.dev> <291402.rc1501993460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291402#discussion_r1501994526
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -17,7 +17,7 @@ callPackage ./generic.nix args {
>    # check the release notes for compatible kernels
>    kernelCompatible =
>      if stdenv'.isx86_64 || removeLinuxDRM
> -    then kernel.kernelOlder "6.9"
> +    then kernel.kernelOlder "6.8"

I would say it’s safe to leave support for zfsUnstable even if it’s not listed as supported
