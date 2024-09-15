From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] haskellPackages: update hackage
Date: Sun, 15 Sep 2024 08:43:32 +0000
Message-ID: <339272.c2351468288@nixpkgs.nixlore.dev>
In-Reply-To: <339272@nixpkgs.nixlore.dev>
References: <339272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339272#issuecomment-2351468288
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symptom is indeed that `System.Random.PCG.Single.initFrozen 0` segfaults in GHCi (at least in the way cabal-doctest ends up invoking it).
