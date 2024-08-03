From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_8,linux_6_9: remove
Date: Sat, 03 Aug 2024 10:14:51 +0000
Message-ID: <331717.rc1702673763@nixpkgs.nixlore.dev>
In-Reply-To: <331717.patch.dc305dc655a0@nixpkgs.nixlore.dev>
References: <331717@nixpkgs.nixlore.dev> <331717.patch.dc305dc655a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331717#discussion_r1702673763
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -17,7 +17,7 @@ callPackage ./generic.nix args {
>    # check the release notes for compatible kernels
>    kernelCompatible = kernel.kernelOlder "6.11";
>  
> -  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_9;
> +  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_6;

It says `kernelOlder "6.11"` above, so we should be able to use linux_6_10 here?
