From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wstunnel: 10.1.0 - 10.1.1
Date: Wed, 04 Sep 2024 15:38:55 +0000
Message-ID: <339545.c2329402203@nixpkgs.nixlore.dev>
In-Reply-To: <339545@nixpkgs.nixlore.dev>
References: <339545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339545#issuecomment-2329402203
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-darwin:
```sh
wstunnel> warning: aws-lc-sys@0.20.1: In file included from /private/tmp/nix-build-wstunnel-10.1.1.drv-0/wstunnel-10.1.1-vendor.tar.gz/aws-lc-sys/aws-lc/crypto/fipsmodule/bcm.c:133:
wstunnel> warning: aws-lc-sys@0.20.1: In file included from /private/tmp/nix-build-wstunnel-10.1.1.drv-0/wstunnel-10.1.1-vendor.tar.gz/aws-lc-sys/aws-lc/crypto/fipsmodule/rand/urandom.c:69:
wstunnel> warning: aws-lc-sys@0.20.1: /nix/store/9av79iiy4ianwnklxx0hl4q55ak9n6ws-Libsystem-1238.60.2/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'
wstunnel> warning: aws-lc-sys@0.20.1: typedef CCCryptorStatus CCRNGStatus;
wstunnel> warning: aws-lc-sys@0.20.1:         ^
wstunnel> warning: aws-lc-sys@0.20.1: In file included from /private/tmp/nix-build-wstunnel-10.1.1.drv-0/wstunnel-10.1.1-vendor.tar.gz/aws-lc-sys/aws-lc/crypto/fipsmodule/bcm.c:133:
wstunnel> warning: aws-lc-sys@0.20.1: /private/tmp/nix-build-wstunnel-10.1.1.drv-0/wstunnel-10.1.1-vendor.tar.gz/aws-lc-sys/aws-lc/crypto/fipsmodule/rand/urandom.c:394:42: error: use of undeclared identifier 'kCCSuccess'
wstunnel> warning: aws-lc-sys@0.20.1:   if (CCRandomGenerateBytes(out, len) == kCCSuccess) {
wstunnel> warning: aws-lc-sys@0.20.1:                                          ^
wstunnel> warning: aws-lc-sys@0.20.1: 2 errors generated.
```
