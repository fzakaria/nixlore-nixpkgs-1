From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: clear executable cache after entering chroot
Date: Mon, 09 Dec 2024 10:30:03 +0000
Message-ID: <355269.c2527527467@nixpkgs.nixlore.dev>
In-Reply-To: <355269@nixpkgs.nixlore.dev>
References: <355269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355269#issuecomment-2527527467
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xaverdh first time I'm testing such a PR, how can I declare my nixpkgs as pointing to yours ?
> 
> I'm using flakes if that helps.

You can build the `nixos-install` script from this pr with
```sh
nix build github:NixOS/nixpkgs/refs/pull/355269/head#nixos-install
```
and then run `./result/bin/nixos-install`
