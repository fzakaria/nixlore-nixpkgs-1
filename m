From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datasette: app fails on aarch64-darwin
Date: Sun, 22 Dec 2024 15:07:16 +0000
Message-ID: <367388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367388
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

PR incoming.

`nix run nixpkgs#datasette` fails on aarch64-darwin:
```
$ nix run .#datasette
Traceback (most recent call last):
  File "/nix/store/0m0nqaphi7hs1nvfwybiy66gqskfxakf-python3.12-datasette-0.65.1/bin/.datasette-wrapped", line 6, in <module>
    from datasette.cli import cli
  File "/nix/store/0m0nqaphi7hs1nvfwybiy66gqskfxakf-python3.12-datasette-0.65.1/lib/python3.12/site-packages/datasette/cli.py", line 17, in <module>
    from .app import (
  File "/nix/store/0m0nqaphi7hs1nvfwybiy66gqskfxakf-python3.12-datasette-0.65.1/lib/python3.12/site-packages/datasette/app.py", line 14, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/99vfh8qp2b8wgjpm71hskcix20y14w45-source`

## Notify maintainers

None listed. Looks like most recent contrib by @natsukium ?

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367388
