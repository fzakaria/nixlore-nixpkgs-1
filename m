From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 05 Apr 2025 21:55:25 +0000
Message-ID: <393287.c2781107920@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2781107920
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

False alarm on the system I'm testing on not being able to boot anything via EFI, I just had to tweak some kernel commandline options and my non-Xen generations boot just fine under EFI Limine 9.2.2, so there's still a Xen + multiboot2 + EFI issue to shake out, or sticking with the current EFI generation code and using efi protocol is the other option.

I'll also update this to bump the bootspec version, and make sure both bootspec versions are published by the module with a deprecation notice.
