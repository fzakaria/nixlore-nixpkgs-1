From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.haskell.documentationTarball: switch to random
Date: Tue, 22 Apr 2025 20:28:26 +0000
Message-ID: <398647.c2822407969@nixpkgs.nixlore.dev>
In-Reply-To: <398647@nixpkgs.nixlore.dev>
References: <398647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398647#issuecomment-2822407969
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may also be dealing with the named, but public library component incorrectly.

This reminds me of ec1bf663722f868d097a217472df1ea0831e37db, which is also about a named library component - but somehow leads to wrong dependencies listed on hackage (?). Not sure whether it's more related than just "named library", though.

> We probably should investigate that still and figure out if we need to change cabal2nix / mkDerivation.

Seems like https://github.com/NixOS/cabal2nix/issues/539 is also related.
