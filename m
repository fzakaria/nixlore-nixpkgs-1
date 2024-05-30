From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblldb.so.18.1 shared library dependencies not correctly set
Date: Thu, 30 May 2024 22:48:47 +0000
Message-ID: <315214.c2140969021@nixpkgs.nixlore.dev>
In-Reply-To: <315214@nixpkgs.nixlore.dev>
References: <315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315214#issuecomment-2140969021
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note how `$ORIGIN/../../../../lib` is the second entry. This is probably what's triggering the resolution into the host.

I do see that on aarch64-linux but things resolve right.
```
 0x000000000000001d (RUNPATH)            ライブラリの runpath: [/nix/store/dz4w1qs5gnxhwx7cwy1yj0yymx81wy85-llvm-18.1.6-lib/lib:$ORIGIN/../../../../lib:/nix/store/czlizmr5dmpxi7ysqknxys82776hldgk-python3-3.11.9/lib:/nix/store/7dbk3ikvlaqs8q8sfm63g9isl85cksk2-lua-5.3.6/lib:/nix/store/phifyhnbqbj37arma514hj8ri47mys76-ncurses-6.4/lib:/nix/store/67zz1fxgn27y2726blaghi26vl6gd1ry-zlib-1.3.1/lib:/nix/store/vibzkb1dx0c48wkc1irrqfi9dzdjlfnp-libedit-20230828-3.1/lib:/nix/store/3lh41b95f2zxdir8d6chdfblkqbmfcqn-libxml2-2.12.7/lib:/nix/store/i74c8hj71pqrgxqykz4nh8p4h0s2iiri-clang-18.1.6-lib/lib:/nix/store/27fg1mkiymj2b344j80kygsbxfcdl5qi-glibc-2.39-52/lib:/nix/store/66qm2gvcb3img7faxli0jv10dahg61qa-gcc-13.2.0-lib/lib]
```
