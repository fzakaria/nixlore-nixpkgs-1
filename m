From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskell.compiler.ghc*: cross-compiled ghc [iteration on alex's PR]
Date: Sun, 08 Sep 2024 19:55:55 +0000
Message-ID: <305392.c2336805140@nixpkgs.nixlore.dev>
In-Reply-To: <305392@nixpkgs.nixlore.dev>
References: <305392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305392#issuecomment-2336805140
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One would have to try `enableDocs = true; enableHaddock = false` and see, because I can't find anything in the GHC documentation that suggests that one implies the other.

I've confirmed that it only influences the manual build which isn't problematic when cross-compiling GHC. We only need/should disable it if it is a hassle to build sphinx for the host platform (e.g. as is the case with musl).
