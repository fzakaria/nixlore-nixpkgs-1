From: "sjLambda" <sjLambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-shell -p emacs30-nox" errors out
Date: Wed, 04 Dec 2024 00:41:41 +0000
Message-ID: <361611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361611
X-GitHub-Login: sjLambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

cannot install emacs30-nox, see attached [error.log]([url]([error.log](https://github.com/user-attachments/files/18000971/error.log)))

## Steps To Reproduce
nix-shell -p emacs30-nox

## Expected behavior

install of emacs30-nox

## Screenshots

see attached error.log

## Additional context

compiling from emacs-git and emacs-unstable works

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.05 (Uakari), 24.05.20241203.bcb6888`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/kc8l8brczqp1zzha5xq001h6qxv1qb8d-source`

## Notify maintainers

[Anderson Torres](https://github.com/AndersonTorres) <[torres.anderson.85@protonmail.com](mailto:torres.anderson.85@protonmail.com)>
[Adam Hose](https://github.com/adisbladis) <[adisbladis@gmail.com](mailto:adisbladis@gmail.com)>
[John Wiegley](https://github.com/jwiegley) <[johnw@newartisans.com](mailto:johnw@newartisans.com)>
[Jason O'Conal](https://github.com/lovek323) <[jason@oconal.id.au](mailto:jason@oconal.id.au)>
[Matthew Bauer](https://github.com/matthewbauer) <[mjbauer95@gmail.com](mailto:mjbauer95@gmail.com)>
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
[error.log](https://github.com/user-attachments/files/18001045/error.log)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361611
