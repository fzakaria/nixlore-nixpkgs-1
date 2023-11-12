From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wolfssl: fix builds on non-x86, non-asm platforms
Date: Sun, 12 Nov 2023 01:59:44 +0000
Message-ID: <266950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266950
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Previously this expression implicitly assumed that the only non-asm platforms were x86_32.  This commit corrects that.

## Things done

- Built on platform(s)
  - [x] powerpc64le-linux
  - [x] mips64el-linux (in progress, cross from x86_64-linux)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/266950
base-commit: 44223898c94d7d9dbe6ab5b5eb254fe9a214eaa1
