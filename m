From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Sat, 12 Apr 2025 17:24:33 +0000
Message-ID: <392228.c2798915771@nixpkgs.nixlore.dev>
In-Reply-To: <392228@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#issuecomment-2798915771
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(not actionable for this PR, just thinking out loud)

When looking at this, I wonder whether we should teach `cabal2nix` to represent the different build targets in a cabal file separately, including their respective dependencies. And then we could have the generic builder build each separately. Hm... now that I write this down, this seems like a generalization of #305958.
