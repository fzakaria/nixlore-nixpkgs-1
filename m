From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: code-cursor: missing task bar icon on plasma wayland
Date: Wed, 20 Nov 2024 08:42:27 +0000
Message-ID: <357504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357504
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When running code-cursor on Plasma Wayland, the window icon is missing from the taskbar. The icon is present in the application menu.

![image](https://github.com/user-attachments/assets/43e14843-c7de-4ce8-a654-41b88185a54f)

## Steps To Reproduce

Steps to reproduce the behavior:

1. switch to unstable channel
2. configure NixOS with plasma wayland session and `code-cursor` package
3. run Cursor from Plasma's launcher
4. window icon is missing in plasma taskbar

## Expected behavior

The taskbar shows the Cursor icon, the same icon shown in the plasma launcher:

![image](https://github.com/user-attachments/assets/7082eedd-08ca-4cab-b291-aaa0571c6e91)

## Screenshots

I added them in the above sections.

## Additional context

This could be an upstream issue, but it has not been reported in their forums, so I thought maybe it's a packaging issue.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11pre706477.dc460ec76cbf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - channels(fazo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@sarahec 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357504
