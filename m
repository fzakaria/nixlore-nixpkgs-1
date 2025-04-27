From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: 0.18.1-1 -> 0.19.1-3
Date: Sun, 27 Apr 2025 18:36:18 +0000
Message-ID: <400153.c2833586110@nixpkgs.nixlore.dev>
In-Reply-To: <400153@nixpkgs.nixlore.dev>
References: <400153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400153#issuecomment-2833586110
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 400153`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mydumper
- mydumper.doc
- mydumper.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mydumper
- mydumper.doc
- mydumper.man

---
### `x86_64-darwin`

  :white_check_mark: 3 packages built:

- mydumper
- mydumper.doc
- mydumper.man

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- mydumper
- mydumper.doc
- mydumper.man

---

aarch64-darwin fails with some of these:
```
/tmp/nix-build-mydumper-0.19.1-1.drv-1/source/src/common.c:1382:7: error: variable 'args' is used uninitialized whenever 'if' condition is false [-Werror,-Wsom>
 1382 |   if (fmt)
      |       ^~~
```
Seems to be a regression.
