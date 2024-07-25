From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.beta: 550.40.07 -> 555.42.02
Date: Thu, 25 Jul 2024 20:45:16 +0000
Message-ID: <313440.c2251364956@nixpkgs.nixlore.dev>
In-Reply-To: <313440@nixpkgs.nixlore.dev>
References: <313440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313440#issuecomment-2251364956
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Forgive me for asking, but will this also be coming to 24.05 or will this only be in unstable until the next NixOS release?
> 
> I can't find a lot of useful information about the process by which package updates filter down to stable, and so far from observation it seems arbitrary what packages come down to stable NixOS releases once they're out.

These are the "offical" criteria for backports:
https://github.com/NixOS/nixpkgs/blob/d88425e91ca77d6041fd0c1801012bcbe0fae56b/CONTRIBUTING.md#criteria-for-backporting-changes

So this won't be backported.

To use this version regardless you can just install it from the nixos-unstable flake input or channel.
