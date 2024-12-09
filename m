From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Settings button doesn't work in GSConnect extension interface (GNOME Extensions App)
Date: Mon, 09 Dec 2024 21:09:06 +0000
Message-ID: <363724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363724
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Pressing the Settings button in the GSConnect extension interface in the [GNOME Extensions App](https://apps.gnome.org/Extensions/) has no effect.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Start the [GNOME Extensions App](https://apps.gnome.org/Extensions/)
2. Open the GSConnect extension interface
3. Press the Settings button

## Expected behavior

The GSConnect settings dialog opens.

(Note: The dialog opens normally via the GNOME system tray > Mobile Devices > Mobile Settings.)

## Additional context

See https://github.com/GSConnect/gnome-shell-extension-gsconnect/issues/1807#issuecomment-2481319983 for a related issue.

## System Info

- OS: NixOS 24.11 (Vicuna)
- GNOME / GNOME Shell: 47.0
- gnome-extensions / gnome-extensions-app: 47.0
- GSConnect: 58

## Notify maintainers

@jtojnar
@babbaj
@doronbehar

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363724
