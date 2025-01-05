From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: fix cross compiling
Date: Sun, 05 Jan 2025 14:47:48 +0000
Message-ID: <370992.c2571651072@nixpkgs.nixlore.dev>
In-Reply-To: <370992@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992#issuecomment-2571651072
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There were issues with darwin compilation related to `fmt`: #367960 (maybe make it darwin only?)

Isn't Darwin only, I had libfmt errors as well.

> this doesn't seem to work for me. it breaks clang and it doesn't seem do what it set out to do, which is build for riscv64. it just uses the build system compiler to build the package and produce binaries for the build system, it seems.

Will investigate further, we might need to do a more advanced substitution. I wasn't aware that it wasn't producing riscv64 binaries. Just looked like it was succeeding.
