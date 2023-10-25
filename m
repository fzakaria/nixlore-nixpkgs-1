From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc: 9.4.6 -> 9.4.7 (backport) [23.05]
Date: Wed, 25 Oct 2023 09:35:10 +0000
Message-ID: <263050.c1778880587@nixpkgs.nixlore.dev>
In-Reply-To: <263050@nixpkgs.nixlore.dev>
References: <263050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263050#issuecomment-1778880587
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the path in `9.4.7.nix` to this file: `Cabal-3.6-paths-fix-cycle-aarch64-darwin.patch`

@ofborg build haskell.packages.ghc947.conduit
