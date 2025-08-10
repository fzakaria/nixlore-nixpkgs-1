From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Sun, 10 Aug 2025 16:57:10 +0000
Message-ID: <422342.c3172766577@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3172766577
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to exclude the file `utils/ghc-toolchain/src/GHC/Toolchain/Tools/Link.hs` from the patch because it wasn't found.

Ignore that, I was applying it to the wrong version. After building GHC 9.12 will the full patch in https://gitlab.haskell.org/ghc/ghc/-/merge_requests/14362, the issue is **not** resolved. My branch of nixpkgs is [here](https://github.com/ncfavier/nixpkgs/commit/ghc-js-patch) in case anyone else wants to try.
