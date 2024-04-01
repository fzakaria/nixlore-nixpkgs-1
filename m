From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.jax: towards fixing dependencies
Date: Mon, 01 Apr 2024 12:12:35 +0000
Message-ID: <297146.c2029665128@nixpkgs.nixlore.dev>
In-Reply-To: <297146@nixpkgs.nixlore.dev>
References: <297146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297146#issuecomment-2029665128
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage btw, chex, optax, distrax, and flax are all independently broken.

- https://github.com/NixOS/nixpkgs/pull/297146 (chex)
- https://github.com/NixOS/nixpkgs/pull/300652 (optax)
- https://github.com/NixOS/nixpkgs/pull/300648 (distrax)
- https://github.com/NixOS/nixpkgs/pull/266467 (flax)

For flax, see my comments on your PR. Sorry that everything is so scattered!
