From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] shortwave: 4.0.1 -> 5.0.0
Date: Mon, 24 Mar 2025 18:21:40 +0000
Message-ID: <386661.c2749039262@nixpkgs.nixlore.dev>
In-Reply-To: <386661@nixpkgs.nixlore.dev>
References: <386661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386661#issuecomment-2749039262
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main addition is the recording feature being overhauled, but it doesn't break the previous functionality by any means. I'll leave it up to you if that still fits into the backport criteria ;)

Sounds OK to me :)

There is a hash mismatch now, according to ofborg:

```
error: hash mismatch in fixed-output derivation '/nix/store/wz0b1j70qyga2ilab7yl6dw2fslb2j7m-shortwave-5.0.0-vendor.tar.gz.drv':
         specified: sha256-DBWg9Xss1ChbPyI3MiN7eTXhSUG37ZaYS/HFxou9d/w=
            got:    sha256-IAbQ5eNdJSQ55ERu0dvcvYDeZGdGRKSSH+2x8fwXOXA=
error: 1 dependencies of derivation '/nix/store/i8d8zjkaakmfv8dvxha6x93mnm4k261d-shortwave-5.0.0.drv' failed to build
```
