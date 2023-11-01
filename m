From: "Rinkakazi" <Rinkakazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Thorium
Date: Wed, 01 Nov 2023 14:19:36 +0000
Message-ID: <264825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264825
X-GitHub-Login: Rinkakazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Chromium fork for Linux, Windows, MacOS, Android, and Raspberry

The fastest browser on Earth.

Highlights:
Flying Thorium
Compiler optimizations include SSE4.2, AVX, AES, and modifications to CFLAGS, LDFLAGS, thinLTO flags, import_instr_limit flags, and PGO, as well as other compiler flags.
LLVM LOOP optimizations as -mllvm flags
Learn more about these compiler optimizations and how they work [Here](https://thorium.rocks/optimizations).
UI Changes and Patches for Linux and Windows that fix bugs, enhance useability, and strengthen privacy/security.

This nets a [8-38% performance](https://thorium.rocks/performance) improvement over vanilla Chromium, depending on the benchmark and OS. See [PATCHES.md](https://github.com/Alex313031/Thorium/blob/main/infra/PATCHES.md) for a detailed overview of all modifications compared to vanilla Chromium regarding performance, security and useability.

**Metadata**

* homepage URL: https://thorium.rocks/
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264825
