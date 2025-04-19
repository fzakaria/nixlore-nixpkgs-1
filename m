From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc9122.cabal2nix-unstable: fix build
Date: Sat, 19 Apr 2025 23:48:38 +0000
Message-ID: <400177.c2816908542@nixpkgs.nixlore.dev>
In-Reply-To: <400177@nixpkgs.nixlore.dev>
References: <400177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400177#issuecomment-2816908542
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally don't really think it's worth / urgent working around these test suite problem?! I'd rather wait for 9.12.3 or look into it in the next cycle.

The cabal2nix failure is a good shout, need to get on compat with the new Cabal in the next days.
