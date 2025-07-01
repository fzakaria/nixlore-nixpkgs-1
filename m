From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] haskell.compiler.ghc94: don't roundtrip C compilation via assembly
Date: Tue, 01 Jul 2025 09:35:38 +0000
Message-ID: <411716.c3023001598@nixpkgs.nixlore.dev>
In-Reply-To: <411716@nixpkgs.nixlore.dev>
References: <411716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411716#issuecomment-3023001598
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the eval + rebuild counts should be fully platform-specific for a while now.

GHC 9.4 on darwin is still broken, but it was before this PR as well. Hopefully we can still fix this, this currently prevents me from updating nixpkgs in PostgREST (where we are still stuck on GHC 9.4, because of the pkgsStatic stuff).
