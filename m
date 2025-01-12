From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `enableStrictShellChecks` breaks Renovate tests
Date: Sun, 12 Jan 2025 12:04:25 +0000
Message-ID: <373166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373166
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug



## Steps to reproduce

Steps to reproduce the behavior:

1. Check out #373131
2. Add `systemd.enableStrictShellChecks = true;` to the machine config in `nixos/tests/renovate.nix`
3. `nix-build --attr nixosTests.renovate`

## Actual behavior

[The test run hangs](https://github.com/NixOS/nixpkgs/pull/373131#issuecomment-2585660817).

## Expected behavior

The test should proceed as normal.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05.20250108.bffc22e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/v0g0bxsd5gw6k0jz2855f8h7l1218925-source`

## Notify maintainers

@Scrumplex

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373166
