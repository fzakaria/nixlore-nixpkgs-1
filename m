From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware - rt8129 - error -ENODEV: unknown chip XID 688, contact r8169 maintainers (see MAINTAINERS file)
Date: Thu, 30 Jan 2025 13:11:06 +0000
Message-ID: <350679.c2624478896@nixpkgs.nixlore.dev>
In-Reply-To: <350679@nixpkgs.nixlore.dev>
References: <350679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350679#issuecomment-2624478896
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Kernel 6.13 is out and should have this fixed (even on nixos-24.11):
> 
> ```
>   boot.kernelPackages = pkgs.linuxPackages_6_13;
> ```
> 
> I can't actually test this because I need zfs and the latest zfs-2.3.0 only supports up to 6.12.

I cannot try it because the NVIDIA kernel is stuck for 6_13 in nix 24.11 stable ;(
