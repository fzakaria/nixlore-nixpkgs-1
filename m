From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak cabal-plan-bounds on 9.6, add myself as maintainer
Date: Sun, 22 Oct 2023 01:03:40 +0000
Message-ID: <261261.c1773960623@nixpkgs.nixlore.dev>
In-Reply-To: <261261@nixpkgs.nixlore.dev>
References: <261261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261261#issuecomment-1773960623
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, for not reacting earlier.
unmarkBroken is more of a tool for downstream users, we use it rarely in nixpkgs.

The workflow here is: 
1. Remove the package names from our broken.yaml file.
2. Run maintainers/scripts/haskell/regenerate-hackage-packages.sh
3. To fit the contributors guide prefix your commit with "haskellPackages.cabal-plan-bounds" or something similar.
