From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Tue, 23 Apr 2024 15:55:49 +0000
Message-ID: <305876.c2072806188@nixpkgs.nixlore.dev>
In-Reply-To: <305876@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#issuecomment-2072806188
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I certainly didn't mean for upstream changes to be a blocker for this PR. I meant

- Should we use `LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY` when version >= 16 and `cxxabi == null`? A question, not a rhetorical one.

- Should we let them know that `LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY` doesn't work with a different c++ ABI library?
