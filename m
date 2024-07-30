From: "m010-cpu" <m010-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxmox-image: add qemu machine type option
Date: Tue, 30 Jul 2024 09:42:30 +0000
Message-ID: <329702.c2257928048@nixpkgs.nixlore.dev>
In-Reply-To: <329702@nixpkgs.nixlore.dev>
References: <329702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329702#issuecomment-2257928048
X-GitHub-Login: m010-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that it isn't obvious what options can be set inside `qemuExtraConf`. The better solution would be to just add a link to PVE's docs for qemu options (https://pve.proxmox.com/wiki/Manual:_qm.conf) in the description of the `qemuExtraConf` option.

I've checked the proxmox documentation again and there's only i440fx and q35 machine available even if qemu has way more types.

https://pve.proxmox.com/wiki/Qemu/KVM_Virtual_Machines

What do you think of keeping the machine type flag and adding the doc link you mentioned so the users can customize the viommu settings since it requires more prerequisites for it to work than a simple flag.
