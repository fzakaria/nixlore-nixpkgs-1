From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sun, 06 Apr 2025 05:08:29 +0000
Message-ID: <393287.c2781223961@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2781223961
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, once https://github.com/NixOS/nixpkgs/pull/395866 is merged, I'll push the commit I've got which uses Limine 9.2.2 and switches the `multiboot` entry for BIOS booting over to using `multiboot2`, as that works on Limine 9.2.2.
