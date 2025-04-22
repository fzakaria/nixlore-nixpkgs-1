From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.58.6 -> 0.59.0
Date: Tue, 22 Apr 2025 14:56:05 +0000
Message-ID: <396553.c2821608983@nixpkgs.nixlore.dev>
In-Reply-To: <396553@nixpkgs.nixlore.dev>
References: <396553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396553#issuecomment-2821608983
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch isn't specific for NixOS nor nixpkgs but provides the ability to build ponyc with an LLVM toolchain. LLVM uses libc++ as the C++ stdlib. For the most part, they are compatible. You just need to refer to it as `libc++.a` instead of `libstdc++.a`. LLVM also provides its own builtins library called compiler-rt, GCC has libgcc_s and libgcc.
