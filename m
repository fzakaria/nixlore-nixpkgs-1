From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_uim_1.8.9-unstable-2024-12-09_=E2=86=92_1.9?= =?utf-8?q?.6?=
Date: Sat, 21 Jun 2025 08:03:38 +0000
Message-ID: <417141.c2993449947@nixpkgs.nixlore.dev>
In-Reply-To: <417141@nixpkgs.nixlore.dev>
References: <417141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417141#issuecomment-2993449947
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build results in `config.status: error: po/Makefile.in.in was not created by intltoolize.`.

Using Autoconf 2.72 results in another error:

```
./configure: line 17680: syntax error near unexpected token `-pedantic'
./configure: line 17680: `AX_CHECK_COMPILE_FLAG(-pedantic)'
```

Maybe related to https://github.com/uim/sigscheme/commit/450042803642e63962111de047add2766e1be2a8, but I have little knowledge about Autoconf.
