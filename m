From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Date: Fri, 01 Dec 2023 15:01:57 +0000
Message-ID: <271461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271461
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am using Gnome Wayland. I am trying to run `code` in the console and get the following warnings:

```console
➜  ~ code
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
```

By the way, I cannot use input method (fcitx5-rime) on Chromium or most Electron apps (including vscode) after some upgrades. Not sure if it is related or I need to open a new issue to report it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `vscode` with `code` in the console
2. observe the warnings

### Expected behavior

- No warnings
- Input method (fcitx5) is functional in vscode

### Notify maintainers

@eadwu 
@Synthetica9 
@amaxine 
@bobby285271 
@Enzime 

@poscat0x04 

### Metadata

```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 24.05 (Uakari), 24.05.20231129.e92039b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/mdl8yp9lzzzjla69qm42sk96p15vym7d-source`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271461
