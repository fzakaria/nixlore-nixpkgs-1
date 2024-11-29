From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_less:_`-R`_is_meant_to_be_set_by_default_but_it_isn?= =?utf-8?q?=E2=80=99t?=
Date: Fri, 29 Nov 2024 10:07:28 +0000
Message-ID: <354377.c2507481486@nixpkgs.nixlore.dev>
In-Reply-To: <354377@nixpkgs.nixlore.dev>
References: <354377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354377#issuecomment-2507481486
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
LESS="-RX#5" PAGER="less -FRX#5" git log -p -n 1
```

This does not work for me on `af51545ec9a44eadf3fe3547610a5cdd882bc34e` of `nixpkgs`, output is still uncolored and unscrollable. I actually created a separate issue about this in #359826
