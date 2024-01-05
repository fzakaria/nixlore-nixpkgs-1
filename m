From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Fri, 05 Jan 2024 20:42:08 +0000
Message-ID: <278498.c1879234009@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1879234009
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sha256-mBTYQuybcFIm1KXYDXAk0+m5qEtmRQT7s/XsS50cV8s=

@OPNA2608 I tried to compile by `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'` but I don't get that error.

If I use the hash you got, I get the same error but hash reversed:
```
error: hash mismatch in fixed-output derivation '/nix/store/vr47ri49fc6w2qqiaw8dh0xzyjhrzrwi-bytecode-viewer-2.12-maven-deps.drv':
         specified: sha256-mBTYQuybcFIm1KXYDXAk0+m5qEtmRQT7s/XsS50cV8s=
            got:    sha256-gmERhg7SJACJk2L/l8fF1LkG7q4WAJOJA8qnHMV5Ubc=
error: 1 dependencies of derivation '/nix/store/bxj64mlim53nhfgvywkbddvw7r7pr1nb-bytecode-viewer-2.12.drv' failed to build
```
