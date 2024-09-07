From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Sat, 07 Sep 2024 13:18:31 +0000
Message-ID: <305392.c2335185033@nixpkgs.nixlore.dev>
In-Reply-To: <305392@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#issuecomment-2335185033
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Successfully (natively) compiled test programs with GHC 8.10.7, 9.4.8 cross compiled from x86_64-linux on aarch64-linux.
- [x] “Ordinary” Cross compilation from x86_64 to aarch64-linux with 9.6.6 still works.
- [x] Native 9.8.2 compiler still works.
