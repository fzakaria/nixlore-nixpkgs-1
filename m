From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: 2.12.3->2.13.0
Date: Mon, 14 Oct 2024 16:30:22 +0000
Message-ID: <348471.rc1799800572@nixpkgs.nixlore.dev>
In-Reply-To: <348471.rc1799792602@nixpkgs.nixlore.dev>
References: <348471@nixpkgs.nixlore.dev> <348471.rc1799792602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348471#discussion_r1799800572
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -23,11 +23,6 @@ stdenv.mkDerivation rec {
>  
>    env.KERNEL_BUILD_DIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
>  
> -  patches = [
> -    # https://github.com/amzn/amzn-drivers/issues/313
> -    ./0001-workaround-patch-for-kernel-6.10.patch

Oh thanks. Missed that
