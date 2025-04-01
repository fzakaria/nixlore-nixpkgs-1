From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Tue, 01 Apr 2025 19:20:24 +0000
Message-ID: <393287.c2770464499@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2770464499
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to test on Limine 9.2.2 and see if we can just use multiboot2 for everything, which would be ideal. If so, I'll adapt the PR to use that approach and drop the EFI booting, and switch the BIOS boot path to use multiboot2 as well.
