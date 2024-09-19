From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs cross compiling for raspberry pi armv6l
Date: Thu, 19 Sep 2024 13:24:12 +0000
Message-ID: <319036.c2360978710@nixpkgs.nixlore.dev>
In-Reply-To: <319036@nixpkgs.nixlore.dev>
References: <319036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319036#issuecomment-2360978710
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix build github:NixOS/nixpkgs/99dc8785f6a0adac95f5e2ab05cc2e1bf666d172#pkgsCross.raspberryPi.nodejs
$ file ./result/bin/node
./result/bin/node: ELF 32-bit LSB executable, ARM, EABI5 version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/ba6dqdyljyj5hjny4z9dpxfbwmlhd2pn-glibc-armv6l-unknown-linux-gnueabihf-2.39-52/lib/ld-linux-armhf.so.3, for GNU/Linux 3.10.0, not stripped
$ ./result/bin/node --version
v20.17.0
```

I'd say this issue has been solved! Thank you all for your effort to fix the build issue :-)
