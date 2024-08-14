From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 14 Aug 2024 13:17:22 +0000
Message-ID: <324911.c2288716817@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2288716817
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, that's certainly a terrible UX! I'll look into reviving the PVH GRUB PR.

Indeed.😅 It is clumsy to build PVH images outside and retrieve them back to build DomU configurations. If the building issue of grub-pvh can be ironed out then it would be great.
 
> Also, did HVM work for you through the `hvmloader`? I managed to boot a simple NixOS ISO from it.

Yes...? (I thought about it for a few seconds, wait, `hvmloader` will be invoked automatically if I try to boot a DomU with `type = "hvm"`, right?)

I was testing with a NixOS installation that was built as an image on Dom0, and tested PVH and HVM with it in a row. But to be safe, I tried more ISOs, including the NixOS LiveCD and FreeBSD installation disk, both of which were booted successfully.
