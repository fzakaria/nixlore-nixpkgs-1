From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync first start GUI can't open web browser to setup account, no icon on panel
Date: Mon, 08 Apr 2024 07:46:38 +0000
Message-ID: <264124.c2042078408@nixpkgs.nixlore.dev>
In-Reply-To: <264124@nixpkgs.nixlore.dev>
References: <264124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264124#issuecomment-2042078408
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Still an issue for me. No changes at all on my reported behaviour above.  Is this not a XDG Portals integration issue as mentioned? I'm now on NixOS 24.05 (unstable):
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9, NixOS, 24.05 (Uakari), 24.05pre594677.3030f185ba6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
With KDE Plasma 6:
```
Operating System: NixOS 24.05
KDE Plasma Version: 6.0.1
KDE Frameworks Version: 6.0.0
Qt Version: 6.6.2
Kernel Version: 6.7.9 (64-bit)
Graphics Platform: Wayland
```
Insync version:
```
$ insync version
Unsetting QT_STYLE_OVERRIDE=
Unsetting QT_QPA_PLATFORMTHEME=
XKB_CONFIG_ROOT=/nix/store/qli5wqnl6p5kzisxya1qqqsh1y134wsq-xkeyboard-config-2.41/share/X11/xkb/
3.8.6.50504
```
