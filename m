From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: 0.12.3 -> 0.13.0
Date: Sat, 06 Jan 2024 06:45:39 +0000
Message-ID: <277316.c1879574792@nixpkgs.nixlore.dev>
In-Reply-To: <277316@nixpkgs.nixlore.dev>
References: <277316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277316#issuecomment-1879574792
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this commit updating `alacritty`, the `nixosTests.sway` loops (bisected).  That currently blocks the nixos-unstable channel.  Example log: https://hydra.nixos.org/build/245727011/nixlog/20

/cc maintainers of the test: @primeos, @Synthetica9
