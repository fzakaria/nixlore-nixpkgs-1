From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.libtorch-ffi: Fix the link to libtorch
Date: Thu, 26 Dec 2024 17:02:02 +0000
Message-ID: <367998.c2562954573@nixpkgs.nixlore.dev>
In-Reply-To: <367998@nixpkgs.nixlore.dev>
References: <367998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367998#issuecomment-2562954573
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, hackage-packages.nix may not be edited manually. You can re do your PR based on the `haskell-updates` branch where `haskellPackages.hasktorch` already points to the 0.2.1.1 version. Small modifications and fixes can be done via overrides in `configuration-common.nix` (for temporary workarounds) and/or `configuration-nix.nix` (for fixes that will always be necessary in nix(pkgs)). There are also platform and compiler specific files if need be.
