From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] abuild: fix build
Date: Mon, 24 Jun 2024 22:42:13 +0000
Message-ID: <322288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322288
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

abuild: fix build

Errors as:
> find: unrecognized: -printf

Log: https://termbin.com/j3w1

Builds with `gnu find`.
I don't know how to fix this with `busybox find`. (Tricky?)
Would this be acceptable? (Question!)

CC @onny @jopejoe1

* Hydra build: https://hydra.nixos.org/build/262910068

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322288
base-commit: a4853d212947c046f71062907bad804cb0cda409
