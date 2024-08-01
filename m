From: "CDaut" <CDaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maltego not launching
Date: Thu, 01 Aug 2024 14:04:11 +0000
Message-ID: <330846.c2263164959@nixpkgs.nixlore.dev>
In-Reply-To: <330846@nixpkgs.nixlore.dev>
References: <330846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330846#issuecomment-2263164959
X-GitHub-Login: CDaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works in a ``nixos/nix:latest`` docker container

1. ``docker run --rm --entrypoint "/bin/sh" -it --name nix  nixos/nix:latest``
2. ``export NIXPKGS_ALLOW_UNFREE=1``
3. ``nix-shell -p maltego``
4. ``maltego``
