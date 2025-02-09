From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.reflex(-dom): override or jailbreak deps on GHC 9.12
Date: Sun, 09 Feb 2025 20:11:37 +0000
Message-ID: <377954.c2646565792@nixpkgs.nixlore.dev>
In-Reply-To: <377954@nixpkgs.nixlore.dev>
References: <377954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377954#issuecomment-2646565792
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also save the headache of refactoring release-cross.nix for another time / PR and just add a quick and dirty additional `pkgsCross` section for ghcjs to `release-haskell.nix`.
