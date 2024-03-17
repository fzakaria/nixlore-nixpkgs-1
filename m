From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5.settings.InputMethod Declarative Configuration not working
Date: Sun, 17 Mar 2024 17:03:22 +0000
Message-ID: <296703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296703
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As part of the process of setting up impermanence, I’m trying to have my fcitx5/mozc setup for Japanese/Swiss German input on a Swiss German keyboard declared in my NixOS configuration. When I then build a fresh VM including the configuration below and try to boot into it, I have a broken configuration. Only the mozc input (as the Off Input Method) is listed in the input configuration GUI and available from the taskbar. I am only able to type in Japanese.

Please see this [thread](https://discourse.nixos.org/t/fcitx5-mozc-japanese-declarative-profile-configuration-not-working/41504) for more details and screenshots.

### Additional context
When I try to add an fcitx5 input method for the swiss german keyboard manually after creating the VM, no German keyboards are listed in the Add Input Method screen in the KDE settings. Could this possibly be an issue relating the locales rather than fcitx5? If so, it should probably be documented with the option.

### Notify maintainers

@NickCao 
@linsui 
@Vonfry 

Apologies for any incorrect notifications.

### Metadata
![image](https://github.com/NixOS/nixpkgs/assets/7414843/739987f3-665d-48a8-b7bb-4f2bb467d870)

### Reproduce
Please find the flake used to generate the VM which exhibits this behavior [here](https://codeberg.org/nickvk/nix-config/commit/39e5f120fa4fed9adb1566c2b02c06c5271a8601).

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296703
