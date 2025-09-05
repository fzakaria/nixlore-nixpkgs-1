From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Fri, 05 Sep 2025 13:32:19 +0000
Message-ID: <422342.r3189396321@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#pullrequestreview-3189396321
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff LGTM. Also double checked any left-overs during rebase, didn't find any.

Changelog entry is there.

Do we need the alias and if so, only for `haskell.compiler.ghcjs` and/or `haskell.packages.ghcjs` or also for the versioned attributes? Seems like we have never added when dropping versions previously, so I'm inclined to not do it here either.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
