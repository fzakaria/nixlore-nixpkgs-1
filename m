From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.itinerary: Remove dependency on libquotient
Date: Sun, 05 Jan 2025 11:04:31 +0000
Message-ID: <371097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371097
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

In NixOS unstable, `kdePackages.itinerary` does not build, because it [depends on libquotient](https://github.com/NixOS/nixpkgs/blob/f33c45a113b5e5e9fcd4db4253ecce96d258a15a/pkgs/applications/kde/itinerary.nix#L59), which depends on olm, which is marked insecure, cf. https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2289025802.

## Request

It would be nice if KDE Itinerary could still be used without the Matrix dependency.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

@ilya-fedin, @K900, @LunNova, @mjm, @NickCao, @SuperSandro2000, @ttuegel

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371097
