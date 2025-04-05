From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Sat, 05 Apr 2025 21:23:29 +0000
Message-ID: <393287.c2781099080@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2781099080
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updating everything that uses xen as a fallback if xenEfi doesn't exist (to address the issue mentioned about old generations), so both versions of the bootspec could be supported (very compatible, but not very clear behaviour)

Bootloader generators in older nixos generations only support "xen" attribute, so it needs to be preserved in new generations bootspecs for some time.

So this attribute has to stay until everyone moves past, and no longer needs to rollback their system.
