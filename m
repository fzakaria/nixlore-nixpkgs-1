From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Sun, 27 Apr 2025 23:01:05 +0000
Message-ID: <379534.c2833681479@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2833681479
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I tested your particular Android composition against #402391, that breaking was a regression and it is fixed with that PR.

```
$ ls result/libexec/android-sdk/ndk
23.1.7779620@  25.1.8937393@  26.1.10909125@
```
