From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Wed, 29 Jan 2025 12:52:34 +0000
Message-ID: <377696.r2580934152@nixpkgs.nixlore.dev>
In-Reply-To: <377696@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#pullrequestreview-2580934152
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[freestanding-toolchain](https://github.com/osdev0/freestanding-toolchain) assumes LLVM toolchains are in PATH so it should be patched to support LLVM toolchains not in path. As a workaround you can try passing all of `AR_FOR_TARGET`, `CC_FOR_TARGET`, `LD_FOR_TARGET`, `OBJCOPY_FOR_TARGET`, `OBJDUMP_FOR_TARGET`, `READELF_FOR_TARGET`.
