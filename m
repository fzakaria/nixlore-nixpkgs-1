From: "gen740" <gen740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: Support for LLVM's `import std`
Date: Tue, 06 Aug 2024 09:05:30 +0000
Message-ID: <332666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332666
X-GitHub-Login: gen740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Since LLVM 19, libc++ includes C++ module sources for `import std`. To utilize these sources, we need to move them to the clang resources directory.

I have created a prototype for this feature, which can be found here: https://github.com/gen740/nixpkgs/commit/1f9b8baad4ed4cc600c57e8b905ee2b21b7d0c5d.

This feature becomes important with CMake 3.30 and later, as it supports [`import std`](https://www.kitware.com/import-std-in-cmake-3-30/).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332666
