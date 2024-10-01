From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: appimage-run: Cannot properly run MuseScore 4.4.2 AppImage
Date: Tue, 01 Oct 2024 02:41:03 +0000
Message-ID: <345632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345632
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using appimage-run to run MuseScore 4.4.2, I cannot click any button on the UI.

### Steps To Reproduce

1. Download [MuseScore 4.4.2 AppImage](https://cdn.jsdelivr.net/musescore/v4.4.2/MuseScore-Studio-4.4.2.242570931-x86_64.AppImage) (SHA256sum: e1882368d554ab59620142b58afb4bc2e42afed7cd24ac37b6f0c4ca9554b89e)
2. Run `appimage-run MuseScore-Studio-4.4.2.242570931-x86_64.AppImage`. The UI should show up.
3. Click any button. The buttons are darkened as a UI response, but nothing happens after that, and the buttons are not lit up again.

### Expected behavior
I can use the app normally like on any other distro.

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.111, NixOS, 24.05 (Uakari), 24.05.5218.23cbb250f3bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345632
