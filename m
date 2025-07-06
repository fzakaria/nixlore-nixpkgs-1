From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: Make all OVMF images from QEMU package available
Date: Sun, 06 Jul 2025 14:48:03 +0000
Message-ID: <421549.c3041865052@nixpkgs.nixlore.dev>
In-Reply-To: <421549@nixpkgs.nixlore.dev>
References: <421549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421549#issuecomment-3041865052
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all the current VMs in production, using `virtualisation.libvirtd` uses these exact images, distributed by QEMU. The `[...].qemu.ovmf` submodule, allowed bringing in a configurable subset of images from `pkgs.OVMF`, compiling them from Debian Salsa hosted repository of edk2; but they were never used for the last 6 years, because of the aforementioned change in libvirt in 2019.
> 
> This PR does not subtly change the threat model for the current users under them.

It is not true that the behaviour has been unchanged for the last 6 years. Only VMs created after https://github.com/NixOS/nixpkgs/pull/365435 are affected. (This is also the reason why the issue about the breakage has only been raised this year.)
