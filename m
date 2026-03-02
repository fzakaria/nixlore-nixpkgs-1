From: "bahrom04" <bahrom04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Mon, 02 Mar 2026 14:58:45 +0000
Message-ID: <274129.c3984911804@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-3984911804
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirn this error on 26.05.20260219.adc26a8

https://github.com/user-attachments/assets/72ce6955-f58e-4a0c-ba00-40365aa557da

The settings of extension gtk4-ding@smedius.gitlab.com had an error:
```
TypeError: can't access property "get_enum", settings is null

Stack trace:
  addActionRowSelector@file:///home/bahrom/.local/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/adwPreferencesWindow.js:478:32
  getAdwPreferencesWindow@file:///home/bahrom/.local/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/adwPreferencesWindow.js:776:29
  fillPreferencesWindow@file:///home/bahrom/.local/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/prefs.js:74:27
  _loadPrefs@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:43:24
  async*ExtensionPrefsDialog@resource:///org/gnome/Shell/Extensions/js/extensionPrefsDialog.js:28:14
  OpenExtensionPrefsAsync@resource:///org/gnome/Shell/Extensions/js/extensionsService.js:138:33
  async*LaunchExtensionPrefsAsync@resource:///org/gnome/Shell/Extensions/js/extensionsService.js:125:14
  _handleMethodCall@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:374:35
  _wrapJSObject/<@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:409:34
  _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
```
