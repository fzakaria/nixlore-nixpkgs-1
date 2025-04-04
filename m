From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Fri, 04 Apr 2025 06:52:21 +0000
Message-ID: <393287.c2777706098@nixpkgs.nixlore.dev>
In-Reply-To: <393287@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#issuecomment-2777706098
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI; in a hobby OS dev project I encountered problems with the memory map when UEFI+multiboot2 were used for booting. Not saying that Limine has a bug but back then it looked to me like a memory corruption in Limine code breaks the memory map

https://github.com/limine-bootloader/limine/issues/356

This might cause the boot issues you are seeing. I never fully investigated the issue, however.

Thanks for investing your time into this!
