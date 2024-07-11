From: "jawadcode" <jawadcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.ghcup
Date: Thu, 11 Jul 2024 17:30:20 +0000
Message-ID: <316585.c2223502312@nixpkgs.nixlore.dev>
In-Reply-To: <316585@nixpkgs.nixlore.dev>
References: <316585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316585#issuecomment-2223502312
X-GitHub-Login: jawadcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had almost forgotten about this issue, I have moved on from using GHCUp and now just install Stack, HLS, GHC and Cabal manually, I'm planning to switch to IOHK's Haskell.nix overlay soon. I guess this issue is no longer relevant given that GHCUp is antithetical to how NixOS works.
