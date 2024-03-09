From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: applet-window-buttons: update for KDE 6
Date: Sat, 09 Mar 2024 10:29:26 +0000
Message-ID: <294478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294478
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The current version of `libsForQt5.applet-window-buttons` is made for Qt5 and needs to be updated for usage with KDE 6 since it does not work anymore.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have applet active
2. Observe an error message that its not made for KDE 6

### Expected behavior
The applet works.

### Additional context
- There is already a [PR to the main repo](https://github.com/psifidotos/applet-window-buttons/pull/214) that fixes the application, Arch uses it to [provide this applet](https://gitlab.archlinux.org/archlinux/packaging/packages/plasma-applet-window-buttons/-/commit/bd7034be7455eb5c979e1e27a668b9db86b8109e) for example. I'm using this myself and it works fairly well.
- Given the maintainer was inactive for a very long time, it is almost safe to assume that this PR won't be merged.
- The patch can be found [here](https://patch-diff.githubusercontent.com/raw/psifidotos/applet-window-buttons/pull/214.patch). 

### Notify maintainers

@dotlambda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
/nix/store/w3cx1ir83mgri4ypsix0121v0mykhqk1-nix-info
copying path '/nix/store/w3cx1ir83mgri4ypsix0121v0mykhqk1-nix-info' from 'https://cache.garnix.io'...
- system: `"x86_64-linux"`
- host os: `Linux 6.7.8-2-cachyos, Garuda Linux, noversion, rolling`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.19.3`
- channels(root): `"home-manager, nixos"`
- nixpkgs: `/nix/store/8ny3r3jvj17ljzc89h9rpfr56a7nyn8c-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294478
