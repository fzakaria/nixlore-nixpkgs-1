From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.22.5 -> 0.25
Date: Mon, 23 Jun 2025 17:15:59 +0000
Message-ID: <405793.c2997254203@nixpkgs.nixlore.dev>
In-Reply-To: <405793@nixpkgs.nixlore.dev>
References: <405793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405793#issuecomment-2997254203
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also broke `libmpt` in `staging` on `x86_64-linux` as:

```
$ nix build --no-link -f. libmtp -L
libmtp> ./configure: line 14075: AC_LIB_PREPARE_PREFIX: command not found
libmtp> ./configure: line 14076: AC_LIB_RPATH: command not found
libmtp> ./configure: line 14081: syntax error near unexpected token `iconv'
libmtp> ./configure: line 14081: `      AC_LIB_LINKFLAGS_BODY(iconv)'
```
