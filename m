From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix incorrect hash for riscv/ppc patch
Date: Wed, 13 Mar 2024 08:48:07 +0000
Message-ID: <295535.c1993841441@nixpkgs.nixlore.dev>
In-Reply-To: <295535@nixpkgs.nixlore.dev>
References: <295535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295535#issuecomment-1993841441
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to what @jopejoe1 said, `nix-prefetch-url` isn't the same as `fetchpatch(2)`.

@OfBorg build pkgsCross.ppc64.systemdMinimal
