From: "cbeauhilton" <cbeauhilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cursor: core dump on login attempt
Date: Fri, 15 Nov 2024 18:04:18 +0000
Message-ID: <356237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356237
X-GitHub-Login: cbeauhilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When I attempt to sign in to a fresh install of cursor, it hangs after I click the "Sign in" button, and then core dumps.

## Steps To Reproduce

Steps to reproduce the behavior:

1. install code-cursor
2. open cursor
3. click Sign in

## Expected behavior

Sign in dialogue opens and I can sign in

## Screenshots

no visible issues, just hangs, journalctl -f shows the core dump (included below)

## Additional context

Running hyprland, with xwayland enabled.

Doesn't seem to matter if I try to run it in Gnome, same issue.

Ditto for Xorg Gnome.

I turned on nix-ld, didn't help.

Happy to provide any parts of my system config you think would be helpful.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11.20241111.dc460ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/4r8s42c9mwfvgdlxv0izb1cmlzrsb5nz-source`

## Notify maintainers

@sarahec

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356237
