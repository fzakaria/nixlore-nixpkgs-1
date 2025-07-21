From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Add `env` argument
Date: Mon, 21 Jul 2025 13:06:45 +0000
Message-ID: <424368.c3096724171@nixpkgs.nixlore.dev>
In-Reply-To: <424368@nixpkgs.nixlore.dev>
References: <424368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424368#issuecomment-3096724171
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tests only happen at eval-time, thus they don't appear in the nixpkgs-review output. But by eval'ing `tests.haskell`, the `env` tests were also run.
