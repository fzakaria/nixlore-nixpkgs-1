From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Make latestCompatibleLinuxPackages always point at a vanilla kernel
Date: Mon, 16 Sep 2024 13:59:26 +0000
Message-ID: <342176.rc1761220324@nixpkgs.nixlore.dev>
In-Reply-To: <342176.patch.af2e61e0a172@nixpkgs.nixlore.dev>
References: <342176@nixpkgs.nixlore.dev> <342176.patch.af2e61e0a172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342176#discussion_r1761220324
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -134,7 +134,7 @@ It's a common issue that the latest stable version of ZFS doesn't support the la
>  available Linux kernel. It is recommended to use the latest available LTS that's compatible
>  with ZFS. Usually this is the default kernel provided by nixpkgs (i.e. `pkgs.linuxPackages`).
>  
> -Alternatively, it's possible to pin the system to the latest available kernel
> +Alternatively, it's possible to pin the system to the latest available mainline kernel

This is not the correct term, since mainline has specific meaning for Kernel versions (e.g., currently only 6.11 is the “mainline” version). We should match what we already call it in Nixpkgs, I guess: “vanilla”. Please also update the commit message and PR desc.
