From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Sun, 10 Aug 2025 14:02:16 +0000
Message-ID: <422342.c3172654974@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3172654974
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you want to override `haskell.compiler.${yourVersion}` instead. Hopefully the haskell package set picks it up. Alternatively, you'll want to use `super.buildPackages.haskell.compiler` (or `super.haskell.packages.….ghc`).
