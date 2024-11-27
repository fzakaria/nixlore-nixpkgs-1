From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium - crash when opening "File" menu.
Date: Wed, 27 Nov 2024 02:18:24 +0000
Message-ID: <359476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359476
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

codium works as normal as far as I can see except when either clicking or using ALT key to access the file menu.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Open codium
2. click "File" on menu bar / hit ALT+F
3. crash

## Expected behavior

The File menu options should be displayed, allowing open/save/save as/etc

## Screenshots

[2024-11-26 17-49-45.webm](https://github.com/user-attachments/assets/75b62a81-514e-4df6-a31b-9cfc93af5c94)

## Additional context

Only extension installed is "[nix-ide](https://marketplace.visualstudio.com/items?itemName=jnoortheen.nix-ide)"

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05beta710087.23e89b7da85c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


## Notify maintainers

@synthetica @bobby285271 @ludovicopiero

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359476
