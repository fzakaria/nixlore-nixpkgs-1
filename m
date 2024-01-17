From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl.java-service-wrapper: mark broken for musl
Date: Wed, 17 Jan 2024 14:41:56 +0000
Message-ID: <281565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281565
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsMusl.java-service-wrapper: mark broken for musl

Errors as:
> logger.c:81:12: fatal error: gnu/libc-version.h: No such file or directory

Tracking issue: https://github.com/NixOS/nixpkgs/issues/281557

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281565
base-commit: e59524560c5401a60f9cf10a06681df30ed25f58
