From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: stackage LTS 23.24 -> LTS 23.27
Date: Mon, 14 Jul 2025 07:55:20 +0000
Message-ID: <424162.c3068227850@nixpkgs.nixlore.dev>
In-Reply-To: <424162@nixpkgs.nixlore.dev>
References: <424162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424162#issuecomment-3068227850
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @turion `monad-bayes` fails on [aarch64-linux](https://hydra.nixos.org/build/301811157), [aarch64-darwin](https://hydra.nixos.org/build/301811159) and [x86_64-darwin](https://hydra.nixos.org/build/301811147) (builds from staging-next).

This is a known machine precision issue, https://github.com/tweag/monad-bayes/issues/368. I think the best solution for now is to disable the tests on these systems.
