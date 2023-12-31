From: "outfoxxed" <outfoxxed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acpid: refactor and add initrd support
Date: Sun, 31 Dec 2023 11:54:01 +0000
Message-ID: <277898.c1872930134@nixpkgs.nixlore.dev>
In-Reply-To: <277898@nixpkgs.nixlore.dev>
References: <277898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277898#issuecomment-1872930134
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why docs are failing. Building locally with the same command CI runs gives this
```
> NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
/nix/store/1zw2hk2x57bg2cb78g9lwfmq7m8qb4ka-nixos-manual-html
```
I did notice that the options listing is missing the `boot.initrd.services.acpid` entries, but I have no idea why.
