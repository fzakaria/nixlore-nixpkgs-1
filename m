From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc: 9.4.6 -> 9.4.7 (backport) [23.05]
Date: Wed, 25 Oct 2023 00:56:27 +0000
Message-ID: <263050.c1778302460@nixpkgs.nixlore.dev>
In-Reply-To: <263050@nixpkgs.nixlore.dev>
References: <263050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263050#issuecomment-1778302460
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm Okay, looks like at least `conduit` builds with ghc947, which is a good sign.

However, it looks like there is an ofborg eval error: https://gist.github.com/GrahamcOfBorg/90e93cab7244d458cd22b68a9bb7507e

Could you take a look at why this is occurring?  We definitely don't want to introduce new eval errors onto a release branch.
