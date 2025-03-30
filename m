From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc9122: init at 9.12.2
Date: Sun, 30 Mar 2025 12:38:15 +0000
Message-ID: <390207.c2764544926@nixpkgs.nixlore.dev>
In-Reply-To: <390207@nixpkgs.nixlore.dev>
References: <390207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390207#issuecomment-2764544926
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hm, that didn't work out too well, yet. both darwin builds are failing somewhere in the bootstrap for GHC 9.6. I observed that elsewhere already, is that expected right now?
> 
> Not expected, but presumably a new regression on haskell-updates.

I can't reproduce the failure. This time GHC 9.6 built fine and I got a random failure somewhere later. Could have been an overloaded community-builder I ran this on.
