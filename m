From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxmox-image: add qemu machine type option
Date: Mon, 29 Jul 2024 18:42:49 +0000
Message-ID: <329702.c2256653225@nixpkgs.nixlore.dev>
In-Reply-To: <329702@nixpkgs.nixlore.dev>
References: <329702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329702#issuecomment-2256653225
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it isn't obvious what options can be set inside `qemuExtraConf`. The better solution would be to just add a link to PVE's docs for qemu options (https://pve.proxmox.com/wiki/Manual:_qm.conf) in the description of the `qemuExtraConf` option.
