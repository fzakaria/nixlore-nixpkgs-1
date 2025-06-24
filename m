From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plover.dev: won't start (has no such extra feature 'gui_qt')
Date: Tue, 24 Jun 2025 01:12:31 +0000
Message-ID: <419420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419420
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Plover just... won't start

### Steps to reproduce
```
~ via  v3.11.12
❯ plover --help
Traceback (most recent call last):
  File "/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/pkg_resources/__init__.py", line 3104, in requires
    deps.extend(dm[safe_extra(ext)])
                ~~^^^^^^^^^^^^^^^^^
KeyError: 'gui_qt'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/6qj4hsggi81jlr3i6cwaqmj4536apzfi-python3.13-plover-4.0.0.dev10/bin/.plover-wrapped", line 6, in <module>
    from plover.scripts.main import main
  File "/nix/store/6qj4hsggi81jlr3i6cwaqmj4536apzfi-python3.13-plover-4.0.0.dev10/lib/python3.13/site-packages/plover/__init__.py", line 7, in <module>
    from plover.i18n import Translator
  File "/nix/store/6qj4hsggi81jlr3i6cwaqmj4536apzfi-python3.13-plover-4.0.0.dev10/lib/python3.13/site-packages/plover/i18n.py", line 7, in <module>
    from plover.oslayer.config import CONFIG_DIR, PLATFORM
  File "/nix/store/6qj4hsggi81jlr3i6cwaqmj4536apzfi-python3.13-plover-4.0.0.dev10/lib/python3.13/site-packages/plover/oslayer/config.py", line 60, in <module>
    for req in plover_dist.requires(('gui_qt',)):
               ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/1jzascxfclrgksjdj84bf99c2m56jzk2-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/pkg_resources/__init__.py", line 3106, in requires
    raise UnknownExtra(f"{self} has no such extra feature {ext!r}") from e
pkg_resources.UnknownExtra: plover 4.0.0.dev10 has no such extra feature 'gui_qt'
```
### Expected behaviour

Plover starts

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250621.4206c4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/si3k775n94ax09w3cjgc5hr2vjs84v7m-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419420
