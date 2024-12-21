From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: 6.6 -> 6.7
Date: Sat, 21 Dec 2024 17:56:54 +0000
Message-ID: <366967.c2558188158@nixpkgs.nixlore.dev>
In-Reply-To: <366967@nixpkgs.nixlore.dev>
References: <366967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366967#issuecomment-2558188158
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg is failing with the following:
```c
./screen.c:42:10: fatal error: term.h: No such file or directory
   42 | #include <term.h>
      |          ^~~~~~~~
compilation terminated.
make[2]: *** [Makefile:57: screen.o] Error 1
make[2]: Leaving directory '/build/brltty-6.7/Drivers/Screen/FileViewer'
make[1]: *** [Makefile:1092: screen-drivers] Error 1
make[1]: Leaving directory '/build/brltty-6.7/Programs'
make: *** [Makefile:49: all] Error 2
error: builder for '/nix/store/qwnkxhp80k49gvvra36vjgxf5a1h6lbm-brltty-6.7.drv' failed with exit code 2;
```
