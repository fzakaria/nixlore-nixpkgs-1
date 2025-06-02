From: "leonardrua" <leonardrua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions.gtk4-desktop-icons-ng-ding: Can't open extension settings
Date: Mon, 02 Jun 2025 05:15:54 +0000
Message-ID: <413134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413134
X-GitHub-Login: leonardrua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I cannot open the extension settings, but the desktop icons appear just fine.
See also: [desktop-icons-ng#147](https://gitlab.com/smedius/desktop-icons-ng/-/issues/147)

### Steps to reproduce

1. Open the extension settings via the Extension Manager or Extensions app
2. See error

### Expected behaviour

I can set the extension preferences.

### Screenshots

![Image](https://github.com/user-attachments/assets/b48988b4-4c9a-4200-a7ec-12bc869afdc7)

### Relevant log output
```console
The settings of extension gtk4-ding@smedius.gitlab.com had an error:

GLib.SpawnError: Gagal menjalankan proses anak "/nix/store/0gcpwbc8jv1v6iz2fxjxjsl8a4514vgi-xdg-user-dirs-0.18/bin/xdg-user-dirs-update/bin/xdg-user-dir" (Not a directory)

Stack trace:
  getCurrentDesktopFolder@file:///run/current-system/sw/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/adwPreferencesWindow.js:694:39
  getAdwPreferencesWindow@file:///run/current-system/sw/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/adwPreferencesWindow.js:227:52
  fillPreferencesWindow@file:///run/current-system/sw/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/prefs.js:65:27
  _loadPrefs@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:39:24
  async*_init@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:24:14
  ExtensionPrefsDialog@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:15:4
  OpenExtensionPrefsAsync@resource:///org/gnome/Shell/Extensions/js/extensionsService.js:138:33
  async*_handleMethodCall@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:373:35
  _wrapJSObject/<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:408:34
  _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-lqx1, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.6.1) 2.29.0`
 - nixpkgs: `/nix/store/ixvvywbvyf8yx0v3bsdy46v0nyw2dcya-source`

### Notify maintainers

@honnip

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413134
