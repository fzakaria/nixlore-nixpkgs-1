From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Wed, 27 Aug 2025 09:36:40 +0000
Message-ID: <393287.c3227490118@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-3227490118
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this is now fully rebased again, including the refactors to the Limine install script which were made recently, the move to by-name for the Xen package, and a few changes which were made to unblock Xen 4.20 - so this should merge cleanly now.

Additionally, I've tested this on my test machine and I was able to boot 4.20.1 Xen with a NixOS 25.11 dom0 successfully via Limine without any specific configuration or any issues. There's an issue with `xenstored` currently on `master` which we're looking into, but that's not related to these changes, but it did block me from testing further than booting up dom0 successfully.
