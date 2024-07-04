From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.cabal_3_12_0_0: fix build
Date: Thu, 04 Jul 2024 17:07:12 +0000
Message-ID: <324492.c2209360973@nixpkgs.nixlore.dev>
In-Reply-To: <324492@nixpkgs.nixlore.dev>
References: <324492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324492#issuecomment-2209360973
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit to `pkgs/development/haskell-modules/configuration-hackage2nix/main.yml` removed. All that is necessary to fix `cabal_3_12_0_0` is the edit in `configuration-common.nix`.
