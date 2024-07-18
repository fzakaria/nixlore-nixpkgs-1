From: "nwellnhof" <nwellnhof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.12.7_=E2=86=92_2.13.2?=
Date: Thu, 18 Jul 2024 17:50:01 +0000
Message-ID: <326637.c2237162698@nixpkgs.nixlore.dev>
In-Reply-To: <326637@nixpkgs.nixlore.dev>
References: <326637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326637#issuecomment-2237162698
X-GitHub-Login: nwellnhof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
raptor2-unstable> /build/source/src/raptor_www_libxml.c:43:3: warning: implicit declaration of function 'xmlNanoHTTPInit' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
raptor2-unstable>    43 |   xmlNanoHTTPInit();
```

You either have to build libxml2 with HTTP or legacy support or build raptor without "www" support.
