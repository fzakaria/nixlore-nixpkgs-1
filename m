From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Mon, 22 Apr 2024 12:33:43 +0000
Message-ID: <305876.r2014631762@nixpkgs.nixlore.dev>
In-Reply-To: <305876@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#pullrequestreview-2014631762
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghostofannalee Thank you for your work on this.

Apologies if you've already addressed this elsewhere: do you know if [`LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY`](https://github.com/llvm/llvm-project/blob/2e7bd22b37cd6f4e266d0512220b983144d9be0b/libcxx/CMakeLists.txt#L245-L247) (available [in LLVM 7+](https://github.com/llvm/llvm-project/commit/058c04c3ddecb4ecc81655c91b7aa0e7a5ef0ab1)) is sufficient for this?

I haven't tested ^ yet but it [seems to do what we want](https://github.com/llvm/llvm-project/blob/2e7bd22b37cd6f4e266d0512220b983144d9be0b/libcxx/src/CMakeLists.txt#L317-L320).
