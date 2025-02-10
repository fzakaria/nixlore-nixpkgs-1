From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: 1.3.2 ->1.3.7
Date: Mon, 10 Feb 2025 02:42:03 +0000
Message-ID: <380265.c2646796735@nixpkgs.nixlore.dev>
In-Reply-To: <380265@nixpkgs.nixlore.dev>
References: <380265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380265#issuecomment-2646796735
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a nix build and got this:
```
buildPhase completed in 1 minutes 33 seconds
error: hash mismatch in fixed-output derivation '/nix/store/hw2416yncipx3wl2x2fjajrh2cz979bx-rustdesk-1.3.7-vendor-staging.drv':
         specified: sha256-1hipDx/xKOkqLj3JvguMZxseEBSSIwdJrT6LSOiEJp4=
            got:    sha256-05VQPrjmzSfWwxAPmeoNqmNxIDrosbFMjY6DqK0NLcY=
error: 1 dependencies of derivation '/nix/store/wjigh7nrx4703n89bnpjy2vwb9lqny7r-rustdesk-1.3.7-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fdd2mgccha8idirqzfwj95n16kpijawg-rustdesk-1.3.7.drv' failed to build
```
