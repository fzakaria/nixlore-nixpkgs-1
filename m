From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.inline-python: fix libraryPkgconfigDepends
Date: Wed, 30 Apr 2025 10:47:59 +0000
Message-ID: <403018.r2806649524@nixpkgs.nixlore.dev>
In-Reply-To: <403018@nixpkgs.nixlore.dev>
References: <403018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403018#pullrequestreview-2806649524
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @mrcjkb, thank you for your contribution.

We currently have a different way of mapping pkg-config dependency names, if I am not mistaken. Namely we add them to this file https://github.com/NixOS/cabal2nix/blob/master/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs.
