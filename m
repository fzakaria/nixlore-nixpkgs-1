From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Tue, 20 Aug 2024 23:41:38 +0000
Message-ID: <324911.c2299935524@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2299935524
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This error is typical when the dom0 kernel is not booted under the Xen hypervisor, so I suspect the bootloader configuration for legacy boot is not generating Xen entries.

Oh. I didn't realise that; on my BIOS machine, GRUB did load the kernel successfully, but the rest of the OS failed later.
