From: "JonasFranke" <JonasFranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modrinth doesn't launch on unstable channel
Date: Thu, 28 Nov 2024 11:13:50 +0000
Message-ID: <359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359820
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The modrinth-app package does not launch when being on unstable channel

## Steps To Reproduce

Steps to reproduce the behavior:

1. add modrinth-app (or modrinth-app-unwrapped) to nixpkgs (unstable)
2. run nixos-rebuild
3. try to start modrinth

## Expected behavior

Modrinth starts as expected

## Screenshots

## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.05 (Uakari), 24.05.6818.6f6076c37180`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@getchoo

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359820
