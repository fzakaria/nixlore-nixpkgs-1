From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Tue, 23 Apr 2024 06:57:57 +0000
Message-ID: <305876.c2071569233@nixpkgs.nixlore.dev>
In-Reply-To: <305876@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#issuecomment-2071569233
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> updated to use `LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=ON`.

blurg. LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY doesn't seem to work on LLVM < 16 so going to revert to the MRI script which works for LLVM 12+. added some tests but going to mark as draft until i have tests and update ready. missed this staging cycle anyway.
