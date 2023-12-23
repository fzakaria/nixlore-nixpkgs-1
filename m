From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen, linux_lqx: add missing top-level attributes
Date: Sat, 23 Dec 2023 02:09:55 +0000
Message-ID: <276175.rc1435436221@nixpkgs.nixlore.dev>
In-Reply-To: <276175.rc1435428297@nixpkgs.nixlore.dev>
References: <276175@nixpkgs.nixlore.dev> <276175.rc1435428297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276175#discussion_r1435436221
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28195,7 +28195,9 @@ with pkgs;
>  
>    # zen-kernel
>    linuxPackages_zen = linuxKernel.packages.linux_zen;
> +  linux_zen = linuxPackages_zen.kernel;

It's pretty inconsistent, the other kernels have a mix of both.
