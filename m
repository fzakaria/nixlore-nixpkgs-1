From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Sat, 13 Apr 2024 11:17:01 +0000
Message-ID: <288624.c2053616959@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2053616959
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> where on contrary all packages are musl based also receiving the same error:

Ok, very good to confirm, that this wasn't about your static build setup, then.

Noting this comment:

```
# export NIX_PATH=nixpkgs=https://github.com/nixOS/nixpkgs/archive/23.05.tar.gz
```

Did you try with 23.11 or latest unstable, too?
