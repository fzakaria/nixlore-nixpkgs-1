From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Tue, 11 Jun 2024 22:44:46 +0000
Message-ID: <317258.r2111572511@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#pullrequestreview-2111572511
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
aseprite> patching file third_party/CMakeLists.txt
aseprite> patch unexpectedly ends in middle of line
aseprite> Hunk #1 succeeded at 33 with fuzz 2 (offset 1 line).
aseprite> applying patch /nix/store/7qzr3v9bsb85mnbyi2ndlps84f923lqp-shared-skia-deps.patch
aseprite> can't find file to patch at input line 3
aseprite> Perhaps you used the wrong -p or --strip option?
aseprite> The text leading up to this was:
aseprite> --------------------------
aseprite> |--- src/laf/cmake/FindSkia.cmake.orig	2022-01-08 02:15:13.417619266 +0100
aseprite> |+++ src/laf/cmake/FindSkia.cmake	2022-01-08 02:15:43.603960491 +0100
aseprite> --------------------------
```
