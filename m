From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Mon, 31 Mar 2025 12:11:24 +0000
Message-ID: <393287.c2766035349@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2766035349
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Limine 9.2.2 is about to be released with the multiboot2 issues fixed, consider rebasing and dropping the EFI chainloading stuff from the Limine install script after 9.2.2 is in master (can't create a PR for that today or in the next few days but if r-ryantm is fast about it I can test and merge it while away from home, I have a testing setup on my phone lol). I'm fine with keeping EFI chainloading if multiboot2 still causes problems.

We can also just merge this as is and tackle this later.
