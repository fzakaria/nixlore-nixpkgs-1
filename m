From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Fix build with gcc-15 for some core software
Date: Sun, 29 Jun 2025 20:58:12 +0000
Message-ID: <421115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421115
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# ncurses: fix build with gcc-15

This is zero-rebuild change for gcc-14, but fixes build with gcc-15, which can be
observed either by trying to build yourself:

```
:b ncurses.override { stdenv = gcc15Stdenv; }
```

or can be seen in [CI logs](https://builds.sr.ht/~kaction/job/1520835).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/421115
base-commit: 436e725a99ab7b9eeb1cf2c4ae03914b09db3ccb
