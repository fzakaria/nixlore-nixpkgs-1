From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] haskell.compiler.ghc94: don't roundtrip C compilation via assembly
Date: Wed, 28 May 2025 13:34:26 +0000
Message-ID: <411716.c2916387534@nixpkgs.nixlore.dev>
In-Reply-To: <411716@nixpkgs.nixlore.dev>
References: <411716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411716#issuecomment-2916387534
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The check-cherry-picks job failed, because the commit is in haskell-updates. Should we update the script to also recognize haskell-updates as an allowed branch to pick from? I think that would make sense.

Did that in #411709.
