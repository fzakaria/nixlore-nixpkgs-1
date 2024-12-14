From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sile:_0.15.7_=E2=86=92_0.15.8?=
Date: Sat, 14 Dec 2024 17:43:35 +0000
Message-ID: <364873.c2543200363@nixpkgs.nixlore.dev>
In-Reply-To: <364873@nixpkgs.nixlore.dev>
References: <364873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364873#issuecomment-2543200363
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still there's an error on Darwin:

```
       > /nix/store/bp2yamylj44byk4flc9czdsf91y42pyv-coreutils-9.5/bin/install -c target/x86_64-apple-darwin/release/librusile.so rusile.so
       > install: cannot stat 'target/x86_64-apple-darwin/release/librusile.so': No such file or directory
       > make[2]: *** [Makefile:1953: rusile.so] Error 1
       > make[2]: Leaving directory '/private/tmp/nix-build-sile-0.15.8.drv-0/sile-0.15.8'
       > make[1]: *** [Makefile:1189: all-recursive] Error 1
       > make[1]: Leaving directory '/private/tmp/nix-build-sile-0.15.8.drv-0/sile-0.15.8'
       > make: *** [Makefile:773: all] Error 2
       For full logs, run 'nix log /nix/store/77ndplr9vr8wwyw4x36jc46rxflak2mg-sile-0.15.8.drv'.
```
