From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 23.21 -> LTS 23.24
Date: Mon, 16 Jun 2025 18:51:50 +0000
Message-ID: <413046.c2977719963@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046#issuecomment-2977719963
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should look over the remaining failures and look into merging soon.

We only have the ghc-specific HLS failures to consider because all others maintained failures depend on `jsaddle-webkit2gtk -> gi-webkit2 -> gi-soup2`.  FWIW this dependency isn't present when building miso/reflex-dom/etc with `pkgsCross.ghcjs.haskell.packages.ghc912`
