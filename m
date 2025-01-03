From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Renaming error: option `services.forgejo.settings.DEFAULT.APP_NAME' does not exist.
Date: Fri, 03 Jan 2025 21:46:57 +0000
Message-ID: <370728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370728
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

If I understand correctly, this means there's a typo in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/forgejo.nix#L56

## Steps To Reproduce

Steps to reproduce the behavior:

1. Clone [this repo](https://gitlab.com/engmark/root)
1. Evaluate `config.services.forgejo` by running for example `nix eval .#nixosConfigurations.ci.config.services.forgejo.appName`

## Actual behavior

> «error: evaluation aborted with the following error message: 'Renaming error: option `services.forgejo.settings.DEFAULT.APP_NAME' does not exist.'»;

## Expected behavior

This should evaluate successfully

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.ee90e6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/l244w5dq4777ywqinrjmbi2gknd50czl-source`

## Notify maintainers

@emilylange @urandom2 @bendlas @adamcstephens @nycodeghg @pyrox0

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370728
