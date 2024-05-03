From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-card: enable Raspberry Pi's mini UART console
Date: Fri, 03 May 2024 10:27:47 +0000
Message-ID: <306814.c2092730483@nixpkgs.nixlore.dev>
In-Reply-To: <306814@nixpkgs.nixlore.dev>
References: <306814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306814#issuecomment-2092730483
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Forgot to answer this:
> 
> > I think it may be better to have per-hardware modules for Raspberry Pi 3/4 aarch64 like `nixos/modules/installer/sd-card/sd-image-raspberrypi.nix`. Or we could enable serial-getty for all these chardevs.
> 
> Nope. The answer is to remove anything device-specific. Not much has been moving precisely within NixOS, but I made notes about [planning for a better NixOS on ARM](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm-and-other-non-x86-64-systems/15346) a while back.

Thanks for the great writeup! It feels right for a unified and platform-agnostic approach. I've investigated on installing NixOS with UEFI and so far I haven't met any problems. I think the best way forward would be not investing into a to-be-deprecated feature.
