From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yubikey not recognised by gpg
Date: Thu, 17 Oct 2024 10:06:39 +0000
Message-ID: <349249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349249
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I keep getting the "insert smart-card with id ..." popup even though the smartcard is inserted when I try to sign a git commit.

### Steps To Reproduce
Steps to reproduce the behavior:
1. have a system on commit 4601c63145f2 or later with git signing enabled
2. try to make a commit
3. the popup keeps coming with "insert card with id"

### Expected behavior
The inserted smartcard is recognised and can be used to sign the commit.

### Additional context
I've bisected the error to start on commit 4601c63145f2. I don't know what changed in ccid, but it broke somthing

### Notify maintainers
@anthonyroussel

### Metadata
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.3, NixOS, 24.11 (Vicuna), 24.11.20241016.4601c63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/cz0kv05l66k9af2facij0gfk1zy3lnyy-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349249
