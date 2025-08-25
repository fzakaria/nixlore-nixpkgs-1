From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] pypy: 7.3.17 -> 7.3.19
Date: Mon, 25 Aug 2025 10:22:13 +0000
Message-ID: <408059.c3219684957@nixpkgs.nixlore.dev>
In-Reply-To: <408059@nixpkgs.nixlore.dev>
References: <408059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408059#issuecomment-3219684957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 408059`
Commit: `ce15db64e647cb08ed0fcda5c08737f3932edabb`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- cvs2svn
- cvs2svn.dist
- fbpanel
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.writers.simple.pypy3NoLibs

  :white_check_mark: 7 packages built:

- cvs2svn
- cvs2svn.dist
- fbpanel
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310

---
### `x86_64-darwin`

  :white_check_mark: 7 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs

---
### `aarch64-darwin`

  :white_check_mark: 7 packages built:

- cvs2svn
- cvs2svn.dist
- nixpkgs-manual
- pypy (pypy2, pypy27)
- pypy3 (pypy311)
- pypy310
- tests.writers.simple.pypy3NoLibs
