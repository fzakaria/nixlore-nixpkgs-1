From: "willswats" <willswats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: sm64coopdx
Date: Wed, 24 Jul 2024 20:55:28 +0000
Message-ID: <329629.c2248882491@nixpkgs.nixlore.dev>
In-Reply-To: <329629@nixpkgs.nixlore.dev>
References: <329629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329629#issuecomment-2248882491
X-GitHub-Login: willswats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to build, this would require providing a rom of sm64, which is probably an issue for nixpkgs

I haven't tried it, but in [generic.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/sm64ex/generic.nix#L19) for the sm64ex package, there are instructions for adding the sm64 rom to the nix store, so I don't think it should be an issue if you do that.
