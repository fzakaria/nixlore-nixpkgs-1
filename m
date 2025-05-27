From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: run tests
Date: Tue, 27 May 2025 23:05:51 +0000
Message-ID: <411442.c2914393770@nixpkgs.nixlore.dev>
In-Reply-To: <411442@nixpkgs.nixlore.dev>
References: <411442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411442#issuecomment-2914393770
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, the tests hang on loongarch64 (and likely also on riscv64); could you add `-DFORCE_PTHREAD_NONVER` to `env.NIX_CFLAGS_COMPILE`, as explained in https://salsa.debian.org/debian/faketime/-/blob/debian/main/debian/rules#L5-10? Thanks!
