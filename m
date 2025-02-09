From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [haskell-updates] haskellPackages: Stackage LTS 23.5 -> 23.8
Date: Sun, 09 Feb 2025 21:59:06 +0000
Message-ID: <380707.c2646618942@nixpkgs.nixlore.dev>
In-Reply-To: <380707@nixpkgs.nixlore.dev>
References: <380707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380707#issuecomment-2646618942
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can test more packages, seeing which parts in configuration-common can/need to be dropped now. How would you prefer to have the feedback on that?

I think it's fine to do that in PRs to haskell-updates once this is merged. The goal of this PR is to just make sure that everything evals and is not terribly broken, e.g. I've made sure that `cabal2nix-unstable` for regenerating the package set still works.
