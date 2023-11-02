From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fastfetch: 2.2.0 -> 2.2.1
Date: Thu, 02 Nov 2023 15:47:27 +0000
Message-ID: <265033.c1790993055@nixpkgs.nixlore.dev>
In-Reply-To: <265033@nixpkgs.nixlore.dev>
References: <265033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265033#issuecomment-1790993055
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 265033` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
>     * fastfetch
> 
> 
> ```
> error: builder for '/nix/store/zj6xy82c2wh641yrsr2jhn23b6gj6fk6-fastfetch-2.2.1.drv' failed with exit code 2;
>        last 10 log lines:
>        > make[1]: *** Waiting for unfinished jobs....
>        > lto1: some warnings being treated as errors
>        > make[3]: *** [/build/ccShElcS.mk:11: /build/cc6X8c9m.ltrans3.ltrans.o] Error 1
>        > lto-wrapper: fatal error: make returned 2 exit status
>        > compilation terminated.
>        > /nix/store/p58l5qmzifl20qmjs3xfpl01f0mqlza2-binutils-2.40/bin/ld: error: lto-wrapper failed
>        > collect2: error: ld returned 1 exit status
>        > make[2]: *** [CMakeFiles/flashfetch.dir/build.make:425: flashfetch] Error 1
>        > make[1]: *** [CMakeFiles/Makefile2:139: CMakeFiles/flashfetch.dir/all] Error 2
>        > make: *** [Makefile:156: all] Error 2
>        For full logs, run 'nix log /nix/store/zj6xy82c2wh641yrsr2jhn23b6gj6fk6-fastfetch-2.2.1.drv'.
> error: 1 dependencies of derivation '/nix/store/ffi4bpc36n9ki3d0sdc6m1skxw6rl75n-review-shell.drv' failed to build
> ```

Welp... so much for just a patch version bump.. lol
