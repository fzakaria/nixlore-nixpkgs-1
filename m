From: "tobz619" <tobz619@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mediasynclite: init at 0.4.2
Date: Sat, 06 Apr 2024 08:44:58 +0000
Message-ID: <294716.c2041019829@nixpkgs.nixlore.dev>
In-Reply-To: <294716@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716#issuecomment-2041019829
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>        > clang -Wall -Wextra -Wundef -Wshadow -Wpointer-arith -Wbad-function-cast -Wcast-align -Wwrite-strings -Wredundant-decls -Wformat-nonliteral -Wnested-externs -pedantic -std=gnu99 -O3 -pthread -D_REENTERANT `pkg-config --cflags gtk+-3.0 libcurl libssl libcrypto` -c ../src/tools.c -o tools.o
>        > ../src/tools.c:490:16: error: call to undeclared library function 'strcasecmp' with type 'int (const char *, const char *)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
>        >             if(strcasecmp(ext, profile.supported_exts[i]) != 0)
>        >                ^
>        > ../src/tools.c:490:16: note: include the header <strings.h> or explicitly provide a declaration for 'strcasecmp'
>        > 1 error generated.
>        > make[1]: *** [Makefile:38: tools.o] Error 1
>        > make[1]: Leaving directory '/private/tmp/nix-build-mediasynclite-0.4.2.drv-0/source/src'
>        > make: *** [Makefile:12: all] Error 2
> ```
I haven't been able to replicate this. How did you do this?
