From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bic: 1.0.0 -> 1.0.0-unstable-2022-02-16
Date: Wed, 14 May 2025 12:03:48 +0000
Message-ID: <406994.c2879943720@nixpkgs.nixlore.dev>
In-Reply-To: <406994@nixpkgs.nixlore.dev>
References: <406994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406994#issuecomment-2879943720
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Testing out the example within the README.md fails in the first line:
>
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-406994]$ bic
> BIC> #include <stdio.h>
> Parser Error: /nix/store/cjmda5agi5ddwf4x43v7x20fm7p39047-glibc-2.40-66-dev/include/bits/stdio.h:58 syntax error, unexpected UNSIGNED.
> ```
>
> Not sure we can do anything about it tho

For me is working :
```
./result/bin/bic
BIC> #include <stdio.h>
BIC> FILE *f;
f
BIC> f = fopen("test.txt", "w");
0x6d41ca0
BIC> fputs("Hello, World!\n", f);
1
BIC> 
```
After test with @Sigmanificient gcc is not propagated
