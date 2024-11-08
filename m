From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?less:_`-R`_is_meant_to_be_set_by_default_but_it_isn=E2=80=99t?=
Date: Fri, 08 Nov 2024 02:43:45 +0000
Message-ID: <354377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354377
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `less` module is enabled by default and tries to set `LESS=-R` in the `LESSKEYIN_SYSTEM` file, but it doesn’t work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `printf '\e[0;31mtest' | less`

### Expected behavior
Red.

### Screenshots
Imagine seeing `ESC[0;31ma` instead of red, and also the `ESC` is inverted.

### Additional context
Maybe a regression?

Current behaviour was introduced in https://github.com/NixOS/nixpkgs/pull/139988. I doubt it’s been broken since then.

### Notify maintainers

cc @AndersonTorres @JohnAZoidberg

cc @colemickens who led me to this bug

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241106.1c07b97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/5sgb0pf69bik9fjx7fx1wvci89c22awj-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354377
