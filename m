From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Mon, 08 Apr 2024 19:29:49 +0000
Message-ID: <288624.c2043503381@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-2043503381
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsStatic` uses musl libc. You have `glibc.static` + a bunch of `pkgsStatic` dependencies listed. This looks like a recipe for failure to me.
