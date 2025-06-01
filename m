From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] pypy: 7.3.17 -> 7.3.19
Date: Sun, 01 Jun 2025 07:53:04 +0000
Message-ID: <408059.c2926759468@nixpkgs.nixlore.dev>
In-Reply-To: <408059@nixpkgs.nixlore.dev>
References: <408059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408059#issuecomment-2926759468
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408059`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fbpanel
- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fbpanel
- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 6 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---

`tests.writers.simple.pypy3NoLibs` seems to be a regression.
