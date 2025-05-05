From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: 9.9p2 -> 10.0p2
Date: Mon, 05 May 2025 14:57:55 +0000
Message-ID: <397626.c2851282074@nixpkgs.nixlore.dev>
In-Reply-To: <397626@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626#issuecomment-2851282074
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the openssh update broke `nixosTests.systemd-initrd-networkd-ssh` which is now hanging:
https://hydra.nixos.org/build/296124987

This is now blocking the `nixos-unstable` channel.  Discussed a bit in [`#staging` chat](https://matrix.to/#/#staging:nixos.org) now.
