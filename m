From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add systemd-resolved when `boot.initrd.systemd.network` is enabled
Date: Wed, 03 Apr 2024 05:34:03 +0000
Message-ID: <301142.c2033567252@nixpkgs.nixlore.dev>
In-Reply-To: <301142@nixpkgs.nixlore.dev>
References: <301142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301142#issuecomment-2033567252
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you missed the line that includes the resolved config file in the initrd as well, so that we get the same config as what we have in stage 2.

https://github.com/ElvishJerricco/stage1-tpm-tailscale/blob/main/initrd-tailscale.nix#L37
