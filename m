From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-analyzer: use current LLVM version
Date: Fri, 18 Oct 2024 10:02:26 +0000
Message-ID: <349410.c2422053630@nixpkgs.nixlore.dev>
In-Reply-To: <349410@nixpkgs.nixlore.dev>
References: <349410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349410#issuecomment-2422053630
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m actually wondering why we have this package. Our main `clang` package ships `scan-build`, though we do patch it additionally in this derivation to respect `NIX_CFLAGS_COMPILE`. Does the `scan-build` in `clang` work? Maybe we should just move the patch into there instead if it’s necessary. cc @Mic92 who added the patch
