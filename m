From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 23:09:29 +0000
Message-ID: <396618.c2781717687@nixpkgs.nixlore.dev>
In-Reply-To: <396618@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#issuecomment-2781717687
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built and tested `pkgsLLVM.u-config`, `pkgsMusl.u-config` and `pkgsi686Linux.u-config` on `x86_64-linux`.

The Clang / LLVM build issues have been resolved by using `memset` and `memcpy` from `libmemory.c`.

I can build `pkgsCross.mingw32.u-config` and `pkgsCross.mingwW64.u-config`, ~but I have no means to test the binaries~ and run them with Wine.

`pkgsCross.riscv64.u-config` works fine in QEMU.
