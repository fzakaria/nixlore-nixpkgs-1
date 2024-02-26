From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.2.2 -> 2.2.3
Date: Mon, 26 Feb 2024 10:46:26 +0000
Message-ID: <290768.rc1502400948@nixpkgs.nixlore.dev>
In-Reply-To: <290768.patch.dddc87e33795@nixpkgs.nixlore.dev>
References: <290768@nixpkgs.nixlore.dev> <290768.patch.dddc87e33795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290768#discussion_r1502400948
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -17,20 +17,20 @@ callPackage ./generic.nix args {
> [...]
> -    then kernel.kernelOlder "6.7"
> +    then kernel.kernelOlder "6.8"
>      else kernel.kernelOlder "6.2";
>  
>    latestCompatibleLinuxPackages = if stdenv'.isx86_64 || removeLinuxDRM
> -    then linuxKernel.packages.linux_6_6
> +    then linuxKernel.packages.linux_6_7
>      else linuxKernel.packages.linux_6_1;

Shouldn't this have been updated?
