From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 21:35:41 +0000
Message-ID: <313497.c2257051496@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#issuecomment-2257051496
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build as-is:
```
Running phase: unpackPhase
unpacking source archive /nix/store/8nj6x2dnjrn521168z292crbg540k2mk-nixos-option.sh
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/8nj6x2dnjrn521168z292crbg540k2mk-nixos-option.sh
do not know how to unpack source archive /nix/store/8nj6x2dnjrn521168z292crbg540k2mk-nixos-option.sh
```
Also is there really no better option than relying on resholve? It uses _python 2_ of all things...
