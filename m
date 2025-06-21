From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 23.21 -> LTS 23.24
Date: Sat, 21 Jun 2025 11:00:53 +0000
Message-ID: <413046.c2993521097@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046#issuecomment-2993521097
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should look over the remaining failures and look into merging soon.

[[🐧❗]](https://hydra.nixos.org/build/299350476) [haskell.packages.ghc947](https://hydra.nixos.org/eval/1816057?filter=haskell.packages.ghc947.haskell-language-server)
[[🐧❗]](https://hydra.nixos.org/build/299350474) [haskell.packages.ghc948](https://hydra.nixos.org/eval/1816057?filter=haskell.packages.ghc948.haskell-language-server)
[[🐧❗]](https://hydra.nixos.org/build/299350475) [haskell.packages.ghc964](https://hydra.nixos.org/eval/1816057?filter=haskell.packages.ghc964.haskell-language-server)

Assuming the GHC 9.6.4 failure is not transient (which it likely is, I think - I'll build it right now), we could just as well drop some minors according to our policy, right? We'd still have to look into GHC 9.4.8, though.
