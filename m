From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wt: 4.11.1 -> 4.11.3
Date: Mon, 20 Jan 2025 16:33:23 +0000
Message-ID: <374339.c2602852358@nixpkgs.nixlore.dev>
In-Reply-To: <374339@nixpkgs.nixlore.dev>
References: <374339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374339#issuecomment-2602852358
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't build the package. Any idea why the hash doesn't match ?

```
unpacking source archive /build/4.11.2.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/309cy3xvqf6axmqhm7bbs3mj829k0zrw-source.drv':
         specified: sha256-3bz1aepk+CfcLJLg+8uVraQQzj4qy5ffixDVSw1snsA=
            got:    sha256-382YhIAWdWoxGpwKPuD4PaPAW+erz0YWyZ/bb14uD7M=
error: 1 dependencies of derivation '/nix/store/h662r2is1x4ix2d2nx62a3mpcf4m3g7z-wt-4.11.2.drv' failed to build
```
