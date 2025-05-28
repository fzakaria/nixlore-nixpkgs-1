From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xow_dongle-firmware: install and use extra firmware blob, linuxPackages.xone: 0.3-unstable-2024-12-23 -> 0.3.1
Date: Wed, 28 May 2025 18:56:15 +0000
Message-ID: <400938.c2917316853@nixpkgs.nixlore.dev>
In-Reply-To: <400938@nixpkgs.nixlore.dev>
References: <400938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400938#issuecomment-2917316853
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah ok, I can bump it to 6.0?

`"6"` should be enough.

```
nix-repl> pkgs.linuxPackages_5_15.kernel.kernelOlder "6"
true

nix-repl> pkgs.linuxPackages_6_1.kernel.kernelOlder "6"
false
```
