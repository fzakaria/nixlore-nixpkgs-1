From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_llvmPackages=5F{12,13,14,15,16,17,18,git}.libcx?= =?utf-8?q?x:_merge_static_libc++ab=E2=80=A6?=
Date: Tue, 23 Apr 2024 15:19:08 +0000
Message-ID: <305876.c2072670497@nixpkgs.nixlore.dev>
In-Reply-To: <305876@nixpkgs.nixlore.dev>
References: <305876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305876#issuecomment-2072670497
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 by "fix it" do you mean backporting `libcxx` build changes to LLVM 12 through 15 to get that build option to work as intended or are you referring to that option's behavior when used with other cxxabi sources (i.e. `libcxxrt`)?
