From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux kernel on riscv64
Date: Tue, 05 Nov 2024 08:00:31 +0000
Message-ID: <351811.c2456478557@nixpkgs.nixlore.dev>
In-Reply-To: <351811@nixpkgs.nixlore.dev>
References: <351811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351811#issuecomment-2456478557
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @skeuchel huh, that's weird. Just to be clear: you're building the kernel from nix on the device itself?
> 
> I didn't enable any additional compiler flags, no.

Yes, natively on a risc-v device, just that it was a pioneer instead of a visionfive 2. 

I had the same binutils path `/nix/store/nv091px0zlim9iysqrg6hsg06509kg69-binutils-2.43.1` a while ago, so yeah it seems the toolchain is the same. However, I could not find a nixpkgs revision where `linuxPackages_latest.kernel` would be `/nix/store/62n7r206nh0a6vfpw76l8b04d5bjnl37-linux-6.11.4.drv`. Did you have any `kernelPatches` configured? If you post the revision and more of your config I could try to build that exact derivation.
