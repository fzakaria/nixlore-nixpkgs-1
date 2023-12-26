From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SteamVR crashes
Date: Tue, 26 Dec 2023 03:07:58 +0000
Message-ID: <276835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276835
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I updated to NixOS 23.11 and tried to start SteamVR again. It does work less than before. In 2022 only the Room Setup did not work (https://github.com/NixOS/nixpkgs/issues/177197), now the whole SteamVR crashes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Connect Valve Index
2. Start Steam
3. Start SteamVR

### Expected behavior
Working SteamVR like in 2019 (https://chaos.social/@davidak/102414382682090253).

### Screenshots

![Screenshot from 2023-12-26 03 11 13](https://github.com/NixOS/nixpkgs/assets/91113/ba1dec3b-d8f6-4862-b9f1-e7c546f72239)

Demo: https://www.youtube.com/watch?v=TQjk7xjmp20 (at the end the whole desktop environment crashes)

### Additional context

AMD Radeon RX 6600 XT GPU
Pantheon desktop (X11)

Terminal output: https://gist.github.com/davidak/232cfb70144a21c9c4dac9043b34bb2c

### Notify maintainers

@Atemu it still works for you? Which NixOS version and GPU do you have? Maybe it only works with Nvidia?

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 23.11 (Tapir), 23.11.1779.cf28ee258fd5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276835
