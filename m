From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: pressure-vessel does not detect pre-generated locales
Date: Thu, 05 Dec 2024 05:17:03 +0000
Message-ID: <354887.c2519173261@nixpkgs.nixlore.dev>
In-Reply-To: <354887@nixpkgs.nixlore.dev>
References: <354887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354887#issuecomment-2519173261
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - well the locale identifier format is slightly different from what I'd expect (even ignoring case, the dash is missing), I'm not sure if that's normal.

```
$ localedef $LOCALE_ARCHIVE --list-archive
C.utf8
en_US.utf8
ja_JP.utf8
vi_VN
vi_VN.utf8
zh_CN.utf8
```
