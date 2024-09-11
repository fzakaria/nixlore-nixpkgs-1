From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2024a -> 2024b
Date: Wed, 11 Sep 2024 12:50:24 +0000
Message-ID: <339913.c2343582747@nixpkgs.nixlore.dev>
In-Reply-To: <339913@nixpkgs.nixlore.dev>
References: <339913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339913#issuecomment-2343582747
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Beautiful:
> 
> ```
> ccuurrlcl:u: r ((7777) err)o rle :rrosre tste titnign( g cert7ificate cfeirl7te) eirfriocr setti:ng certifi acate file: /n/no-certto--fcielret.cr-tf
> ei file: /nloe.crt-
> cert-file.crt
> curl: (77) error setting certificate file: /no-cert-file.crt
> clang -o date -DHAVE_LINK=0 -DZIC_BLOAT_DEFAULT=\"fat\"  date.o localtime.o strftime.o 
> make: *** [Makefile:992: theory.ck] Error 1
> make: *** Waiting for unfinished jobs....
> ```
> 
> (from [#340523 (comment)](https://github.com/NixOS/nixpkgs/pull/340523#issuecomment-2343524170))

FWIW, here's my log, which is a bit clearer :) 

```
curl: (77) error setting certificate file: /no-cert-file.crt
curl: (77) error setting certificate filcurl: (77) error setting certificate file: /no-cert-file.crt
curl: (77) e: /no-cert-file.crt
error setting certificate file: /no-cert-file.crt
make: *** [Makefile:992: tz-how-to.ck] Error 1
make: *** Waiting for unfinished jobs....
```
