From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix for #311024
Date: Tue, 14 May 2024 11:41:12 +0000
Message-ID: <311025.r2055100963@nixpkgs.nixlore.dev>
In-Reply-To: <311025@nixpkgs.nixlore.dev>
References: <311025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311025#pullrequestreview-2055100963
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

GHC_PACKAGE_PATH should be restored at the end like it is in configurePhase.

As for the commit message, better would be a prefix of haskellPackages.mkDerivation since that's more precisely what changes. Also note that it is not exactly accurate to say this is due to GHC 9.10 – Cabal 3.12.0.0 caused this problem.
