From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler: backport patch for unix 32bit type size issue
Date: Thu, 16 Jan 2025 15:25:43 +0000
Message-ID: <374323.c2596023060@nixpkgs.nixlore.dev>
In-Reply-To: <374323@nixpkgs.nixlore.dev>
References: <374323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374323#issuecomment-2596023060
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Patch applies cleanly wherever we pick it.
- [x] Tested compilation of `haskell.packages.ghc9121.jailbreak-cabal`.
