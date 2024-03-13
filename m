From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix incorrect hash for riscv/ppc patch
Date: Wed, 13 Mar 2024 08:14:45 +0000
Message-ID: <295535.c1993786341@nixpkgs.nixlore.dev>
In-Reply-To: <295535@nixpkgs.nixlore.dev>
References: <295535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295535#issuecomment-1993786341
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I fetch the patch I still get the hash from the original commit:

```
$ nix-prefetch-url https://github.com/systemd/systemd/commit/8040fa55a1cbc34dede3205a902095ecd26c21e3.patch
path is '/nix/store/7r5bq0pdrbwxrx85hrg4z6qz535gd1q8-8040fa55a1cbc34dede3205a902095ecd26c21e3.patch'
0l8jk0w0wavagzck0vy5m0s6fhxab0hpdr4ib111bacqrvvda3kd
```
and normally this should be stable (unlike tarballs). Any idea what could be happening?
