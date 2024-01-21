From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc96: 9.6.3 -> 9.6.4
Date: Sun, 21 Jan 2024 22:55:34 +0000
Message-ID: <282651.c1902793805@nixpkgs.nixlore.dev>
In-Reply-To: <282651@nixpkgs.nixlore.dev>
References: <282651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282651#issuecomment-1902793805
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already done on `haskell-updates` in b53d8e6cdb122b40c1666629da1f7fac0f72a7ec. Cherry-picking this onto master is probably okay if you wanna do it since `haskell-updates` is going to take a bit with regression fixing after the compiler update.

Updating the default compiler version is also tricky for this reason since we aren't at a Stackage snapshot with 9.6.4 yet, I'll have to check if that's feasible before merging the package set update.
