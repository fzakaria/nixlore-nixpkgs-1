From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorch-bin: 2.5.0 -> 2.7.0
Date: Tue, 03 Jun 2025 08:35:21 +0000
Message-ID: <412902.c2934139636@nixpkgs.nixlore.dev>
In-Reply-To: <412902@nixpkgs.nixlore.dev>
References: <412902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412902#issuecomment-2934139636
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hasktorch seems to be a recent addition judging by https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.haskellPackages.hasktorch.x86_64-linux, and modifying the massive https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/haskell-modules/hackage-packages.nix without conflicting with the mass-pulls from hackage/stackage like https://github.com/NixOS/nixpkgs/pull/413046 is pretty challenging, especially with the dancing between the `master` and `staging` branches that would be required.

@junjihashimoto do you use it yourself? If yes could give us some pointers on fixing it?
