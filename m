From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: consolidate info on manual linux kernel configs
Date: Thu, 23 Nov 2023 15:17:23 +0000
Message-ID: <263056.rc1403513342@nixpkgs.nixlore.dev>
In-Reply-To: <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
References: <263056@nixpkgs.nixlore.dev> <263056.patch.1d7ee9ff0901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263056#discussion_r1403513342
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
> @@ -84,77 +84,17 @@ available parameters, run `sysctl -a`.
> [...]
> -$ nix-build '<nixpkgs>' -A linuxPackages.kernel.dev
> -$ nix-shell '<nixpkgs>' -A linuxPackages.kernel
> -$ unpackPhase
> -$ cd linux-*
> -$ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox modules
> -# insmod ./drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.ko
> -```
> +[Moved](https://nixos.org/nixpkgs/manual#sec-linux-kernel-developing-modules) to the Nixpkgs manual.

```suggestion
This section was moved to the [Nixpkgs manual](https://nixos.org/nixpkgs/manual#sec-linux-kernel-developing-modules).
```
