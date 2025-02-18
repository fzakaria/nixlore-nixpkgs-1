From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixStatic (bash: Argument list too long)
Date: Tue, 18 Feb 2025 06:40:45 +0000
Message-ID: <357949.c2664745324@nixpkgs.nixlore.dev>
In-Reply-To: <357949@nixpkgs.nixlore.dev>
References: <357949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357949#issuecomment-2664745324
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the latest job in the Hydra job [`nix:master:buildStatic:x86_64-linux`](https://hydra.nixos.org/job/nix/master/buildStatic.x86_64-linux) is indeed from 2024-06-11.

The relevant job seems to be [`nix:master:buildStatic.nix-everything.x86_64-linux`](https://hydra.nixos.org/job/nix/master/buildStatic.nix-everything.x86_64-linux). It doesn't seem to provide download URL like before.
