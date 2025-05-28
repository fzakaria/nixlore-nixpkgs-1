From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Wed, 28 May 2025 18:20:00 +0000
Message-ID: <400938.c2917219811@nixpkgs.nixlore.dev>
In-Reply-To: <400938@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#issuecomment-2917219811
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are the failed builds an issue? I did update the broken kernel version to 5.15

not "to", but "older than"

```
nix-repl> pkgs.linuxPackages_5_15.kernel.kernelOlder "5.15"
false
```
