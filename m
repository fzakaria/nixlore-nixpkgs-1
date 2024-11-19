From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk-rs: 0.5.1 -> 0.5.2
Date: Tue, 19 Nov 2024 03:23:20 +0000
Message-ID: <356353.c2484627283@nixpkgs.nixlore.dev>
In-Reply-To: <356353@nixpkgs.nixlore.dev>
References: <356353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356353#issuecomment-2484627283
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 356353`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gurk-rs

Weird error on darwin community builder.. lol
```bash
 cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2G0KA3I30IJMN/Cocoa-3MON0LI0S2WF0.pcm': 'No such file or directory'
┃        >   cargo:warning=In file included from objc/notify.m:1:
┃        >   cargo:warning=objc/notify.h:1:9: fatal error: could not build module 'Cocoa'
┃        >   cargo:warning=#import <Cocoa/Cocoa.h>
┃        >   cargo:warning= ~~~~~~~^
┃        >   cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2G0KA3I30IJMN/CoreServices-U92Y0EZNA19C.pcm': 'No such file or directory'
┃        >   cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2G0KA3I30IJMN/Foundation-3GAPJMVYJZSH2.pcm': 'No such file or directory'
┃        >   cargo:warning=error: unable to open output file '/homeless-shelter/.cache/clang/ModuleCache/2G0KA3I30IJMN/ObjectiveC-1ONP05PEXK7R6.pcm': 'No such file or directory'
┃        >   cargo:warning=5 errors generated.
