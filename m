From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heroic: winetricks GUI does not open
Date: Wed, 09 Jul 2025 12:37:27 +0000
Message-ID: <423767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423767
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The Winetricks GUI cannot open when umu is enabled 

### Steps to reproduce

1. Download a game in Heroic
2. Right-click -> Settings
3. Wine tab -> Winetricks -> Open Winetricks GUI
4. Get error

To work around the issue, checkmark 'Disable umu' in the Advanced options of a game. Winetricks GUI will then open.

Issue does not occur in the Heroic flatpak app.

### Expected behaviour

Winetricks opens

### Screenshots

_No response_

### Relevant log output

```console
2069406260
INFO: umu-launcher version 1.2.7 (3.13.4 (main, Jun  3 2025, 15:34:24) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[370111]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[370111]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[370111]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[370111]: W: Found more than one possible drirc.d data directory from provider

pressure-vessel-wrap[370111]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"

ProtonFixes[370295] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

Proton: Running winetricks verbs in prefix: dlls list

Done

INFO: umu-launcher version 1.2.7 (3.13.4 (main, Jun  3 2025, 15:34:24) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[371976]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[371976]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[371976]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[371976]: W: Found more than one possible drirc.d data directory from provider
pressure-vessel-wrap[371976]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"

ProtonFixes[372163] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

Proton: Running winetricks verbs in prefix: fonts list

Done

INFO: umu-launcher version 1.2.7 (3.13.4 (main, Jun  3 2025, 15:34:24) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[373212]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[373212]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[373212]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[373212]: W: Found more than one possible drirc.d data directory from provider
pressure-vessel-wrap[373212]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"

ProtonFixes[373397] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

ProtonFixes[373397] INFO: Running protonfixes on "GE-Proton10-8", build at 2025-07-02 02:24:12+00:00.

ProtonFixes[373397] INFO: Running checks
ProtonFixes[373397] INFO: All checks successful

ProtonFixes[373397] WARN: Game title not found in CSV
ProtonFixes[373397] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[373397] INFO: No store specified, using UMU database

ProtonFixes[373397] INFO: Using global defaults for UNKNOWN (winetricks-gui)

ProtonFixes[373397] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[373397] INFO: No store specified, using UMU database

ProtonFixes[373397] INFO: Using global protonfix for UNKNOWN (winetricks-gui)

ProtonFixes[373397] INFO: Installing winetricks gui

ProtonFixes[373397] INFO: Using winetricks verb "gui"

Executing cd /nix/store/ibbxmskmz1qigagawsgbfzlqna3cp425-proton-ge-custom/bin/protonfixes/files/bin

------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------

INFO: umu-launcher version 1.2.7 (3.13.4 (main, Jun  3 2025, 15:34:24) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[373212]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[373212]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[373212]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[373212]: W: Found more than one possible drirc.d data directory from provider
pressure-vessel-wrap[373212]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"

ProtonFixes[373397] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

ProtonFixes[373397] INFO: Running protonfixes on "GE-Proton10-8", build at 2025-07-02 02:24:12+00:00.

ProtonFixes[373397] INFO: Running checks
ProtonFixes[373397] INFO: All checks successful

ProtonFixes[373397] WARN: Game title not found in CSV
ProtonFixes[373397] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[373397] INFO: No store specified, using UMU database

ProtonFixes[373397] INFO: Using global defaults for UNKNOWN (winetricks-gui)

ProtonFixes[373397] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[373397] INFO: No store specified, using UMU database

ProtonFixes[373397] INFO: Using global protonfix for UNKNOWN (winetricks-gui)

ProtonFixes[373397] INFO: Installing winetricks gui

ProtonFixes[373397] INFO: Using winetricks verb "gui"

Executing cd /nix/store/ibbxmskmz1qigagawsgbfzlqna3cp425-proton-ge-custom/bin/protonfixes/files/bin

------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------

------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------

Using winetricks 20250102-next - sha256sum: cad07aa4609655d3197b044549a9bb5498d9fd43a6f9b22c6927e18c4f3f669e with wine-10.0 (Staging) and WINEARCH=win64

INFO: umu-launcher version 1.2.7 (3.13.4 (main, Jun  3 2025, 15:34:24) [GCC 14.3.0])

INFO: steamrt3 updates disabled, skipping

pressure-vessel-wrap[373212]: W: Found more than one possible libdrm data directory from provider

pressure-vessel-wrap[373212]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[373212]: W: "run/opengl-driver/share/drirc.d" is unlikely to appear in "/run/host"
pressure-vessel-wrap[373212]: W: Found more than one possible drirc.d data directory from provider
pressure-vessel-wrap[373212]: W: "run/opengl-driver-32/share/drirc.d" is unlikely to appear in "/run/host"

ProtonFixes[373397] WARN: [CONFIG]: Parent directory "/home/keenan/.config/protonfixes" does not exist. Abort.

ProtonFixes[373397] INFO: Running protonfixes on "GE-Proton10-8", build at 2025-07-02 02:24:12+00:00.

ProtonFixes[373397] INFO: Running checks
ProtonFixes[373397] INFO: All checks successful

ProtonFixes[373397] WARN: Game title not found in CSV
ProtonFixes[373397] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[373397] INFO: No store specified, using UMU database

ProtonFixes[373397] INFO: Using global defaults for UNKNOWN (winetricks-gui)

ProtonFixes[373397] INFO: Non-steam game UNKNOWN (winetricks-gui)
ProtonFixes[373397] INFO: No store specified, using UMU database

ProtonFixes[373397] INFO: Using global protonfix for UNKNOWN (winetricks-gui)

ProtonFixes[373397] INFO: Installing winetricks gui

ProtonFixes[373397] INFO: Using winetricks verb "gui"

Executing cd /nix/store/ibbxmskmz1qigagawsgbfzlqna3cp425-proton-ge-custom/bin/protonfixes/files/bin

------------------------------------------------------
winetricks latest version check update disabled
------------------------------------------------------

------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------

Using winetricks 20250102-next - sha256sum: cad07aa4609655d3197b044549a9bb5498d9fd43a6f9b22c6927e18c4f3f669e with wine-10.0 (Staging) and WINEARCH=win64

winetricks GUI enabled, using zenity 3.32.0


(zenity:374256): Gtk-WARNING **: 12:34:59.077: Could not load a pixbuf from /org/gtk/libgtk/icons/16x16/status/image-missing.png.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../../../../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /org/gtk/libgtk/icons/16x16/status/image-missing.png: Unrecognized image file format (gdk-pixbuf-error-quark, 3)

Aborted (core dumped)

Unknown arg Bail

Usage: /nix/store/ibbxmskmz1qigagawsgbfzlqna3cp425-proton-ge-custom/bin/protonfixes/files/bin/winetricks [options] [command|verb|path-to-verb] ...
Executes given verbs.  Each verb installs an application or changes a setting.

Options:
    --country=CC      Set country code to CC and don't detect your IP address
-f, --force           Don't check whether packages were already installed
    --gui             Show gui diagnostics even when driven by commandline
    --gui=OPT         Set OPT to kdialog or zenity to override GUI engine
    --isolate         Install each app or game in its own bottle (WINEPREFIX)
    --self-update     Update this application to the last version
    --update-rollback Rollback the last self update
    --no-clean        Don't delete temp directories (useful during debugging)
    --optin           Opt in to reporting which verbs you use to the Winetricks maintainers
    --optout          Opt out of reporting which verbs you use to the Winetricks maintainers
-q, --unattended      Don't ask any questions, just install automatically
-t  --torify          Run downloads under torify, if available
    --verify          Run (automated) GUI tests for verbs, if available
-v, --verbose         Echo all commands as they are executed
-h, --help            Display this message and exit
-V, --version         Display version and exit

Commands:
list                  list categories
list-all              list all categories and their verbs
apps list             list verbs in category 'applications'
benchmarks list       list verbs in category 'benchmarks'
dlls list             list verbs in category 'dlls'
fonts list            list verbs in category 'fonts'
settings list         list verbs in category 'settings'
list-cached           list cached-and-ready-to-install verbs
list-download         list verbs which download automatically
list-manual-download  list verbs which download with some help from the user
list-installed        list already-installed verbs
arch=32|64            create wineprefix with 32 or 64 bit, this option must be
                      given before prefix=foobar and will not work in case of
                      the default wineprefix.
prefix=foobar         select WINEPREFIX=/home/keenan/.local/share/wineprefixes/foobar
annihilate            Delete ALL DATA AND APPLICATIONS INSIDE THIS WINEPREFIX

ProtonFixes[373397] WARN: Winetricks failed running verb "gui" with status 1.

Proton: 
Proton: Executable is inside wine prefix, launching normally.

fsync: up and running.

Done
```

### Additional context

Saw this post on Reddit and confirmed the issue on my end. https://reddit.com/r/NixOS/comments/1lvd9lb/heroic_games_launcher_zenity_gtk_error/

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250706.1fd8bad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/i5zbq5by44gz4w1v0kwdcv2d8vacqhd1-source`

### Notify maintainers

@aidalgol 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423767
