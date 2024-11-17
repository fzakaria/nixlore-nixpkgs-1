From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma + Microsoft Edge: install site as app - fails to launch "Could not find the program"
Date: Sun, 17 Nov 2024 21:47:05 +0000
Message-ID: <356815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356815
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Web sites installed as apps from Microsoft Edge won't launch. Instead an error pops up: "Could not find the program 'microsoft-edge-stable'"

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add `microsoft-edge` to `systemPackages`
2. Open Messenger.com in Edge
3. Using the menu click "Apps" -> "Install this site as an app"
4. Try launching Messenger from the system menu

## Expected behavior

Messenger should appear

## Screenshots

![image](https://github.com/user-attachments/assets/b9fd70de-b5e6-47e3-a81a-6cdd2ab77d3f)

## Additional context
NixOS 24.11
Plasma 6 desktop

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11beta708443.057f63b6dc1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"home-manager, nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@rhysmdnz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356815
