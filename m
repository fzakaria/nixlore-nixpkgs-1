From: "jakimfett" <jakimfett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jami (QT): GLib-GIO-ERROR - No GSettings schemas
Date: Wed, 25 Oct 2023 18:11:12 +0000
Message-ID: <263383.c1779801370@nixpkgs.nixlore.dev>
In-Reply-To: <263383@nixpkgs.nixlore.dev>
References: <263383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263383#issuecomment-1779801370
X-GitHub-Login: jakimfett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error on KDE Plasma:
```
Using Qt runtime version: 6.5.2
"notify server name: Plasma, vendor: KDE, version: 5.27.7, spec: 1.2"
"Using locale: en_US"
No accounts to migrate
Screen saver dbus interface:  "org.freedesktop.ScreenSaver"
Can't update current account info data for ""
Main window loaded using OpenGLRhi
qt.dbus.integration: QDBusConnection: name 'cx.ring.Ring' had owner '' but we thought it was ':1.74'
NetworkManager client initialized, version:   , daemon running: no , networking enabled: no
no primary network connection detected, check network settings

(jami:15941): GLib-GIO-ERROR **: 11:05:54.329: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)
```

```console
[jakimfett@obsidian:~/hub/dev/mintotp]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.4448.5550a85a087c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"nixos-23.05.4448.5550a85a087c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
