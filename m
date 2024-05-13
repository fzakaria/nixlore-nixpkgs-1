From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tubeup: cannot launch due to `TypeError: 'module' object is not callable`
Date: Mon, 13 May 2024 04:00:07 +0000
Message-ID: <311257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311257
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to run `tubeup` and get this:
```
Traceback (most recent call last):
  File "/nix/store/491nxbz4mzi3naxa4pbmmskqfkfxm4bf-python3.11-tubeup-2023.9.19/bin/.tubeup-wrapped", line 9, in <module>
    sys.exit(__main__())
             ^^^^^^^^^^
TypeError: 'module' object is not callable
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the package `python3Packages.tubeup`.
2. Run command `tubeup`.

### Expected behavior

### Screenshots

### Additional context

Tried both 23.11 and master. The same result.

### Notify maintainers

@marsam

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.86, NixOS, 23.11 (Tapir), 23.11.7071.71bae31b7dbc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311257
