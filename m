From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?gnomeExtensions.pop-shell:_Keyboard_shortcuts_aren=E2=80=99t_li?= =?utf-8?q?sted_in_settings?=
Date: Sun, 26 May 2024 23:30:10 +0000
Message-ID: <314969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314969
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Pop Shell [reportedly](https://github.com/pop-os/shell/issues/1400#issuecomment-1194771765) defines keyboard shortcuts that can be configured via GNOME’s settings, but they are missing.

### Steps To Reproduce

1. Enable `gnomeExtensions.pop-shell` and re–log in.
2. View *Settings* → *Keyboard* → *View and Customize Shortcuts*.

### Expected behavior

The available keyboard shortcuts include *Move, resize, and swap windows* → *Move window left outside management mode*.

### Additional context

I can see the keyboard shortcuts [listed in the Pop Shell source](https://github.com/pop-os/shell/blob/aafc9458a47a68c396933c637de00421f5198a2a/keybindings/10-pop-shell-move.xml) but I’m not sure how to make GNOME use them.

### Notify maintainers

@genofire

### Metadata

```console
$ nix-info --markdown
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.91, NixOS, 23.11 (Tapir), 23.11.7237.46397778ef1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nix-math, nixos-23.11, nixos-hardware"`
 - channels(ak): `"community-vscode-extensions, home-manager-23.11.tar.gz, nix-colors, rust-overlay, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314969
