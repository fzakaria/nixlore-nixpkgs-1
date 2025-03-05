From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 12:53:54 +0000
Message-ID: <386368.r2661021839@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#pullrequestreview-2661021839
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Python code, bootspec stuff and initrd secrets need reviewing from someone who knows more about them. Otherwise looks good to me, trying to set up a semi-automated testing environment for myself but I'm having issues with `nixos-rebuild build-vm-with-bootloader` on my device (freezes when building the disk image, issue not related to this PR) so I haven't tested BIOS, i686 or aarch64. I'll comment when I can confirm these work. In the meantime, testing on real hardware would be appreciated.

Reviewed-by: lzcunt <lzcunt@users.noreply.github.com>
