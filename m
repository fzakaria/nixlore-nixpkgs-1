From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspellDicts add fa-IR (Persian)
Date: Thu, 09 Nov 2023 00:26:43 +0000
Message-ID: <264409.c1802972815@nixpkgs.nixlore.dev>
In-Reply-To: <264409@nixpkgs.nixlore.dev>
References: <264409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264409#issuecomment-1802972815
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! @wegank you merged a few language updates, mind taking a look?
- [x] confirming commit message
- [x] builds
- [x] license / homepage matches
- [x] testing -- ran on some test data and looked reasonable (to a non-Persian speaker)
```sh
nix build .\#hunspellDicts.fa-ir .\#hunspell
result-1-bin/bin/hunspell -d result/share/hunspell/fa-IR <(curl -Ls 'https://raw.githubusercontent.com/b00f/lilak/master/test/text[1-11]' )
```
```
فارسی شکر است

هیچ جای دنیا تر و خشک را مثل ایران با هم نمی‌سوزانند. پس از پنج سال در به دری و
خون جگری هنوز چشمم از بالای صفحه‌ی کشتی به خاک پاک ایران نیفتاده بود که آواز گیل

 00: یا
 01: ای
 02: ین
 03: نی
 04: ید
 05: دی
 06: می
 07: ری
 08: وی
 09: بی
 10: تی
 11: یس
 12: سی
 13: شی

[SPACE] R)epl A)ccept I)nsert U)ncap S)tem Q)uit e(X)it or ? for help
```
