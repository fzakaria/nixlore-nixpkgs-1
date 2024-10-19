From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: Add 'Using `-static` outside a `isStatic` platform'
Date: Sat, 19 Oct 2024 22:00:33 +0000
Message-ID: <344985.c2424232334@nixpkgs.nixlore.dev>
In-Reply-To: <344985@nixpkgs.nixlore.dev>
References: <344985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344985#issuecomment-2424232334
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Inspired by someone wanting to build a `riscv-busybox-initramfs` and just
> > adding `pkgsCross.riscv32.stdenv.cc` to `nativeBuildInputs`
> 
> What is `riscv-busybox-initramfs`? Could you make a repro for this? (even though it isn't really a bug)

It was just something in the matrix cross room, I don't have it.
