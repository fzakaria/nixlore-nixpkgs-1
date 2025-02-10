From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mkDerivation: Replace testTarget with testTargets
Date: Mon, 10 Feb 2025 18:51:53 +0000
Message-ID: <306283.c2648945890@nixpkgs.nixlore.dev>
In-Reply-To: <306283@nixpkgs.nixlore.dev>
References: <306283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306283#issuecomment-2648945890
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for this taking so long. I've now added a warning @maralorn. 
It looks like `cabal2nix` has some hard-coded overrides that always generate `testTarget` attrs for some packages, so we'd have to change that to avoid the deprecation message with something like https://github.com/NixOS/cabal2nix/pull/646
