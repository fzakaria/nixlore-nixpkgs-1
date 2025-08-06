From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Wed, 06 Aug 2025 16:24:12 +0000
Message-ID: <383165.c3160810689@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-3160810689
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Oh by "drive[r]" I just meant the slang term from pair-programming meaning that means "[person that does the] typing". The person that is *not* typing during the pair programming does the "initiative-taking", or "driving" in that sense.

A good first step is just to create a GHC derivation that *just* builds the compile itself. No base or anything else. GHC is now "reinstallable", which means that once a few missing bits of source code are symlinked in place, that shuold "just work" with very few hacks. I doing that, with one/both of us looking at a screen share as you do it, should easily be within your ability :).
