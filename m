From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: towards fixing dependencies
Date: Mon, 01 Apr 2024 11:53:45 +0000
Message-ID: <297146.c2029643281@nixpkgs.nixlore.dev>
In-Reply-To: <297146@nixpkgs.nixlore.dev>
References: <297146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297146#issuecomment-2029643281
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 297146` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.bambi
- python311Packages.bambi.dist

  14 packages failed to build:

- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.equinox
- python311Packages.equinox.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout

  4 packages built:

- python311Packages.chex
- python311Packages.chex.dist
- python312Packages.chex
- python312Packages.chex.dist
