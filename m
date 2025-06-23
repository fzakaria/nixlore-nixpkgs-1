From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Mon, 23 Jun 2025 12:15:59 +0000
Message-ID: <405793.c2996266430@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2996266430
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broke `html2text` build on `x86_64-linux` as:

```
configure.ac:20: the top level
configure:3512: error: possibly undefined macro: AC_LIB_PREPARE_PREFIX
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
configure:3513: error: possibly undefined macro: AC_LIB_RPATH
configure:3518: error: possibly undefined macro: AC_LIB_LINKFLAGS_BODY
configure:4808: error: possibly undefined macro: AC_LIB_APPENDTOVAR
```
