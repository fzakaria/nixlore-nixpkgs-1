From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Thu, 16 Oct 2025 17:08:50 +0000
Message-ID: <416089.c3411834355@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-3411834355
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once the bfd patch described [here](https://trofi.github.io/posts/340-profiling-binutils-linkers-in-nixpkgs.html) has been released or applied in Nixpkgs, we can justifiably remove the gold conditionals. (The lld performance improvements compared to even ld.gold are still pretty juicy.)
