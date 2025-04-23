From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.packages.ghc9122.cabal2nix-unstable: fix build
Date: Wed, 23 Apr 2025 21:38:06 +0000
Message-ID: <400177.c2825556320@nixpkgs.nixlore.dev>
In-Reply-To: <400177@nixpkgs.nixlore.dev>
References: <400177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400177#issuecomment-2825556320
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, I guess I forgot to check the build output. In fact cabal2nix doesn't build, yet here. That's because I only updated the -unstable version, but that doesn't change the version 2.20 used in `haskell.packages.ghc9122.cabal2nix`. Fixed the PR title accordingly ;).

The hydra build for `haskell.packages.ghc9122.cabal2nix` will only succeed once we make a release and the next bump.
