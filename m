From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Fri, 04 Apr 2025 02:56:53 +0000
Message-ID: <393287.c2777441085@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2777441085
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested against Limine 9.2.2, and whilst I am able to use multiboot2 in BIOS mode now without any issues, there seems to be some issue causing Xen's multiboot kernel to hang when booted via multiboot2 in UEFI Limine. I'm going to dig into it a little more, however I don't get serial output or any other signs that the Xen hypervisor has booted at all in EFI+Multiboot2 xen boots. The original error around not being able to find a load address however is resolved, even on EFI, so it's a step further.
