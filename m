From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Renaming error: option `services.etebase-server.settings.secret_file' does not exist.'
Date: Fri, 03 Jan 2025 21:40:48 +0000
Message-ID: <370726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370726
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

If I understand correctly, this means there's a typo in https://github.com/NixOS/nixpkgs/blob/ad53f9b801dc6b679692d9ab8f511dab18d333f7/nixos/modules/services/misc/etebase-server.nix#L30

## Steps To Reproduce

Steps to reproduce the behavior:

1. Evaluate `config.services.etebase-server`

## Actual behavior

> «error: evaluation aborted with the following error message: 'Renaming error: option `services.etebase-server.settings.secret_file' does not exist.'»;"

## Expected behavior

Should evaluate.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.ee90e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/l244w5dq4777ywqinrjmbi2gknd50czl-source`

## Notify maintainers

@felschr @phaer

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370726
