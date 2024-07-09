From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.ghcup
Date: Tue, 09 Jul 2024 07:58:32 +0000
Message-ID: <316585.c2216871449@nixpkgs.nixlore.dev>
In-Reply-To: <316585@nixpkgs.nixlore.dev>
References: <316585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316585#issuecomment-2216871449
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct.

ghcup does not distribute a ghc variant which works under nixpkgs. Nixos users should install ghc via Nix. Users of other distros should use the standard ghcup installer, imo.
