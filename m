From: "neodix42" <neodix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_neither_use_nor_compile_static_readline_libra?= =?utf-8?q?ry?=
Date: Wed, 14 Feb 2024 08:05:29 +0000
Message-ID: <288624.c1943254392@nixpkgs.nixlore.dev>
In-Reply-To: <288624@nixpkgs.nixlore.dev>
References: <288624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288624#issuecomment-1943254392
X-GitHub-Login: neodix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An interesting observation. Maybe it is not only static linking issue. If I change above the section and remove flags for ./configure the build fails with same error.
```
  configurePhase = ''
   ./configure
  '';
```

at the same time if I completely remove configurePhase section, the readline compiles ok, but no static library gets created.
