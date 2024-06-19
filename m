From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: wrap up loose ends in js context
Date: Wed, 19 Jun 2024 14:26:11 +0000
Message-ID: <321004.c2178852588@nixpkgs.nixlore.dev>
In-Reply-To: <321004@nixpkgs.nixlore.dev>
References: <321004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321004#issuecomment-2178852588
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am just wondering whether it makes sense to build ghcjs-base. Is it maybe also distributed with ghcjs?

Not sure but this seems to be building fine
https://github.com/NixOS/nixpkgs/blob/e9a349aea9bf98bd8929575034c231cc08cff584/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix#L21-L26

and the custom package expression has been here from the start https://github.com/NixOS/nixpkgs/commit/ba25b274f4bb0240a8ffa71e41b55712930af3d8#diff-23ecfe4f32ee3203aa1fe2663504d2294c0e4bb69836df5de72003dec50ea62dR21-R23

so maybe not worth touching it for ghcjs itself? 

As for the js backend, ghcjs-base is a normal package AFAICT
