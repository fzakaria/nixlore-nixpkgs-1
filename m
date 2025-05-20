From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Linux kernels 2025-05-19
Date: Tue, 20 May 2025 03:49:59 +0000
Message-ID: <408709.rc2096821290@nixpkgs.nixlore.dev>
In-Reply-To: <408709.patch.28ea08fde964@nixpkgs.nixlore.dev>
References: <408709@nixpkgs.nixlore.dev> <408709.patch.28ea08fde964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408709#discussion_r2096821290
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11200,6 +11200,8 @@ with pkgs;
>    linux_6_12_hardened = linuxKernel.kernels.linux_6_12_hardened;
>    linuxPackages_6_13_hardened = linuxKernel.packages.linux_6_13_hardened;
>    linux_6_13_hardened = linuxKernel.kernels.linux_6_13_hardened;
> +  linuxPackages_6_14_hardened = linuxKernel.packages.linux_6_13_hardened;
> +  linux_6_14_hardened = linuxKernel.kernels.linux_6_13_hardened;

Oops, typo
