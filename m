From: "Codeleiche" <Codeleiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Odoo 17 can't generate PDF for print in Manufacturing
Date: Sun, 08 Dec 2024 22:25:17 +0000
Message-ID: <363387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363387
X-GitHub-Login: Codeleiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
can't print Production Orders in Manufacturing Module
## Steps To Reproduce

Steps to reproduce the behavior:

1. Open Manufacturing
2. select one or more Manufacturing orders
3. select print -> Production Order

```
Traceback (most recent call last):
  File "/nix/store/8w212ka7fwibc6nzmx75big1jpgqy9r9-python3.10-reportlab-4.2.4/lib/python3.10/site-packages/reportlab/graphics/renderPM.py", line 44, in _getPMBackend
    import rlPyCairo as M
ModuleNotFoundError: No module named 'rlPyCairo'

During handling of the above exception, another exception occurred: ...
```
## Expected behavior

Display PDF


## Additional context

Possible missing dependency but printing in any other Module works as expected

## Metadata
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux
copying path '/nix/store/m1p78gqlc0pw3sdbz3rdhklzm0g26g96-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 25.05 (Warbler), 25.05.20241207.22c3f2c`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.25.2`
 - nixpkgs: `/nix/store/avxvalb7xf8x4avmrbcvn1vr5yy46kxs-source`

## Notify maintainers

@mkg20001
@siriobalmelli 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363387
