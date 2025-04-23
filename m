From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libblake3: fix FreeBSD cross-compile builds
Date: Wed, 23 Apr 2025 22:12:20 +0000
Message-ID: <401250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401250
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes `libblake3` cross-compile builds for FreeBSD.

It also patches `tbb` to fix the tests on FreeBSD and Windows.

Follows from discussion at https://github.com/NixOS/nixpkgs/pull/401156

- Built on platform(s)
  - [x] mingw32
  - [x] x86_64-freebsd
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/401250
base-commit: 8068b83e286f005b27d10f1293df06926af04278
