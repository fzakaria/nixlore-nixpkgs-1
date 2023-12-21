From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fstar: fstarlib / fstar.lib not being installed anymore
Date: Thu, 21 Dec 2023 17:27:49 +0000
Message-ID: <275866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275866
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In the F* package, it appears that `fstarlib` / `fstar.lib` is not being installed anymore:
```bash
$ ls /nix/store/gpfmizgg7d98p5a2c53iii2vlf9dqbng-fstar-2023.09.03/lib/ocaml/4.14.1/site-lib/fstarlib/
total 0
```
This makes it impossible to build programs written in F* and extracted to OCaml.

I suspect this problem was introduced in 20b2d94235fd3319653b48741eaa54b8a9137b41, as I believe in NixOS 23.05 this problem didn't exist.

### Steps To Reproduce

1. Build / install fstar.
2. Look inside the Nix store installation directory to see the `fstarlib` / `fstar.lib` OCaml lib was not installed.

### Expected behavior

I expected the library to be installed.

### Notify maintainers

cc @marsam @gebner @pnmadelaine

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275866
