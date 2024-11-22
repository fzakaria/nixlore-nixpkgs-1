From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: set `rust.rustcTarget` for ucrtAarch64
Date: Fri, 22 Nov 2024 19:33:12 +0000
Message-ID: <357847.c2494643480@nixpkgs.nixlore.dev>
In-Reply-To: <357847@nixpkgs.nixlore.dev>
References: <357847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357847#issuecomment-2494643480
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is MINGW based and using the LLVM ABI. This is also what's reported by the CLANGARM64 [MSYS2 environment](https://www.msys2.org/docs/environments) this example is inspired by
