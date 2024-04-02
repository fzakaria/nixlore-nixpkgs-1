From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffutils-3.10-riscv64-linux on qemu
Date: Tue, 02 Apr 2024 14:04:01 +0000
Message-ID: <300550.c2032136788@nixpkgs.nixlore.dev>
In-Reply-To: <300550@nixpkgs.nixlore.dev>
References: <300550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300550#issuecomment-2032136788
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully reproduced the issue by emulating RISC-V on an x86 machine.

So this could be caused by a QEMU bug.

I suggest you update the title to make it clear that it only happens with binfmt emulation.
