From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix build with clang 19
Date: Mon, 17 Mar 2025 15:18:17 +0000
Message-ID: <383990.c2729921636@nixpkgs.nixlore.dev>
In-Reply-To: <383990@nixpkgs.nixlore.dev>
References: <383990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383990#issuecomment-2729921636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383990`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- kexi
- libsForQt5.discover
- libsForQt5.kreport
- plasma5Packages.discover
- plasma5Packages.kreport
- python312Packages.orange3
- python312Packages.orange3.dist
- python313Packages.orange3
- python313Packages.orange3.dist
- trojita

  :x: 14 packages failed to build:

- kdeltachat
- kgeotag
- libsForQt5.marble (plasma5Packages.marble)
- libsForQt5.marble.dev (plasma5Packages.marble.dev)
- luminanceHDR
- natron
- plasticity
- python313Packages.magicgui
- python313Packages.magicgui.dist
- python313Packages.napari-npe2
- python313Packages.napari-npe2.dist
- python313Packages.pyside2
- python313Packages.pyside2-tools
- zombietrackergps

  :white_check_mark: 244 packages built:

- CuboCore.corepdf
- amarok (amarok-kf5)
- amarok.doc (amarok-kf5.doc)
- bitbox
- breath-theme
- calamares
- calamares-nixos
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- clipgrab
- colloid-kde
- colloid-kde.sddm
- csound-qt
- deepin.deepin-reader
- deltatouch
- eagle
- faust2sc
- foxdot (python312Packages.foxdot)
- foxdot.dist (python312Packages.foxdot.dist)
- freecad
- freecad-wayland
- frescobaldi
- frescobaldi.dist
- gepetto-viewer (python312Packages.gepetto-viewer)
- gepetto-viewer-corba (python312Packages.gepetto-viewer-corba)
- gepetto-viewer-corba.doc (python312Packages.gepetto-viewer-corba.doc)
- gepetto-viewer.bin (python312Packages.gepetto-viewer.bin)
- gepetto-viewer.dev (python312Packages.gepetto-viewer.dev)
- gepetto-viewer.doc (python312Packages.gepetto-viewer.doc)
- gfie
- gitqlient
- globalprotect-openconnect
- gpsbabel-gui
- gpsbabel-gui.doc
- graphite-kde-theme
- huggle
- jellyfin-media-player
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- kbibtex
- kchmviewer
- kiwix
- kmymoney
- labplot
- latte-dock
- layan-kde
- lgogdownloader
- libsForQt5.akonadi-calendar (plasma5Packages.akonadi-calendar)
- libsForQt5.akonadi-calendar-tools (plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-calendar-tools.dev (plasma5Packages.akonadi-calendar-tools.dev)
- libsForQt5.akonadi-calendar.dev (plasma5Packages.akonadi-calendar.dev)
- libsForQt5.akonadi-contacts (plasma5Packages.akonadi-contacts)
- libsForQt5.akonadi-contacts.dev (plasma5Packages.akonadi-contacts.dev)
- libsForQt5.akonadi-import-wizard (plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadi-import-wizard.dev (plasma5Packages.akonadi-import-wizard.dev)
- libsForQt5.akonadiconsole (plasma5Packages.akonadiconsole)
- libsForQt5.akregator (plasma5Packages.akregator)
- libsForQt5.akregator.dev (plasma5Packages.akregator.dev)
- libsForQt5.alkimia (plasma5Packages.alkimia)
- libsForQt5.angelfish (plasma5Packages.angelfish)
- libsForQt5.applet-window-appmenu (plasma5Packages.applet-window-appmenu)
- libsForQt5.arianna (plasma5Packages.arianna)
- libsForQt5.aura-browser (plasma5Packages.aura-browser)
- libsForQt5.bismuth (plasma5Packages.bismuth)
- libsForQt5.calendarsupport (plasma5Packages.calendarsupport)
- libsForQt5.calendarsupport.dev (plasma5Packages.calendarsupport.dev)
- libsForQt5.eventviews (plasma5Packages.eventviews)
- libsForQt5.eventviews.dev (plasma5Packages.eventviews.dev)
- libsForQt5.falkon (plasma5Packages.falkon)
- libsForQt5.fcitx5-chinese-addons (plasma5Packages.fcitx5-chinese-addons)
- qt5Full (qt5.full)
- libsForQt5.ghostwriter (plasma5Packages.ghostwriter)
- libsForQt5.incidenceeditor (plasma5Packages.incidenceeditor)
- libsForQt5.incidenceeditor.dev (plasma5Packages.incidenceeditor.dev)
- libsForQt5.kaccounts-providers (plasma5Packages.kaccounts-providers)
- libsForQt5.kaddressbook (plasma5Packages.kaddressbook)
- libsForQt5.kalarm (plasma5Packages.kalarm)
- libsForQt5.kalgebra (plasma5Packages.kalgebra)
- libsForQt5.kalgebra.dev (plasma5Packages.kalgebra.dev)
- libsForQt5.kde-cli-tools (plasma5Packages.kde-cli-tools)
- libsForQt5.kdepim-addons (plasma5Packages.kdepim-addons)
- libsForQt5.kdepim-runtime (plasma5Packages.kdepim-runtime)
- libsForQt5.kdeplasma-addons (plasma5Packages.kdeplasma-addons)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- libsForQt5.kgpg (plasma5Packages.kgpg)
- libsForQt5.khotkeys (plasma5Packages.khotkeys)
- libsForQt5.khotkeys.bin (plasma5Packages.khotkeys.bin)
- libsForQt5.khotkeys.dev (plasma5Packages.khotkeys.dev)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libsForQt5.kio-gdrive (plasma5Packages.kio-gdrive)
- libsForQt5.kmail (plasma5Packages.kmail)
- libsForQt5.kmail-account-wizard (plasma5Packages.kmail-account-wizard)
- libsForQt5.kmail.doc (plasma5Packages.kmail.doc)
- libsForQt5.kmailtransport (plasma5Packages.kmailtransport)
- libsForQt5.kmailtransport.dev (plasma5Packages.kmailtransport.dev)
- libsForQt5.kmenuedit (plasma5Packages.kmenuedit)
- libsForQt5.knotes (plasma5Packages.knotes)
- libsForQt5.konqueror (plasma5Packages.konqueror)
- libsForQt5.kontact (plasma5Packages.kontact)
- libsForQt5.korganizer (plasma5Packages.korganizer)
- libsForQt5.krohnkite (plasma5Packages.krohnkite)
- libsForQt5.ksystemstats (plasma5Packages.ksystemstats)
- libsForQt5.kwin-dynamic-workspaces (plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (plasma5Packages.kwin-tiling)
- libsForQt5.kzones (plasma5Packages.kzones)
- libsForQt5.libgravatar (plasma5Packages.libgravatar)
- libsForQt5.libgravatar.dev (plasma5Packages.libgravatar.dev)
- libsForQt5.libkdepim (plasma5Packages.libkdepim)
- libsForQt5.libkgapi (plasma5Packages.libkgapi)
- libsForQt5.libksieve (plasma5Packages.libksieve)
- libsForQt5.libksieve.dev (plasma5Packages.libksieve.dev)
- libsForQt5.libksysguard (plasma5Packages.libksysguard)
- libsForQt5.libksysguard.bin (plasma5Packages.libksysguard.bin)
- libsForQt5.libksysguard.dev (plasma5Packages.libksysguard.dev)
- libsForQt5.mailcommon (plasma5Packages.mailcommon)
- libsForQt5.mailcommon.dev (plasma5Packages.mailcommon.dev)
- libsForQt5.mailimporter (plasma5Packages.mailimporter)
- libsForQt5.mauikit-calendar (plasma5Packages.mauikit-calendar)
- libsForQt5.mbox-importer (plasma5Packages.mbox-importer)
- libsForQt5.merkuro (plasma5Packages.merkuro)
- libsForQt5.messagelib (plasma5Packages.messagelib)
- libsForQt5.messagelib.dev (plasma5Packages.messagelib.dev)
- libsForQt5.parachute (plasma5Packages.parachute)
- libsForQt5.pim-data-exporter (plasma5Packages.pim-data-exporter)
- libsForQt5.pim-sieve-editor (plasma5Packages.pim-sieve-editor)
- libsForQt5.pimcommon (plasma5Packages.pimcommon)
- libsForQt5.pimcommon.dev (plasma5Packages.pimcommon.dev)
- libsForQt5.plasma-bigscreen (plasma5Packages.plasma-bigscreen)
- libsForQt5.plasma-browser-integration (plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (plasma5Packages.plasma-disks)
- libsForQt5.plasma-disks.bin (plasma5Packages.plasma-disks.bin)
- libsForQt5.plasma-disks.dev (plasma5Packages.plasma-disks.dev)
- libsForQt5.plasma-mobile (plasma5Packages.plasma-mobile)
- libsForQt5.plasma-remotecontrollers (plasma5Packages.plasma-remotecontrollers)
- libsForQt5.plasma-systemmonitor (plasma5Packages.plasma-systemmonitor)
- libsForQt5.plasma-vault (plasma5Packages.plasma-vault)
- libsForQt5.plasma-workspace (plasma5Packages.plasma-workspace)
- libsForQt5.plasma-workspace.dev (plasma5Packages.plasma-workspace.dev)
- libsForQt5.powerdevil (plasma5Packages.powerdevil)
- qt5.qtwebengine (libsForQt5.qtwebengine)
- qt5.qtwebengine.bin (libsForQt5.qtwebengine.bin)
- qt5.qtwebengine.dev (libsForQt5.qtwebengine.dev)
- qt5.qtwebview (libsForQt5.qtwebview)
- qt5.qtwebview.bin (libsForQt5.qtwebview.bin)
- qt5.qtwebview.dev (libsForQt5.qtwebview.dev)
- libsForQt5.systemsettings (plasma5Packages.systemsettings)
- libsForQt5.systemsettings.bin (plasma5Packages.systemsettings.bin)
- libsForQt5.systemsettings.dev (plasma5Packages.systemsettings.dev)
- libsForQt5.tokodon (plasma5Packages.tokodon)
- libsForQt5.xdg-desktop-portal-kde (plasma5Packages.xdg-desktop-portal-kde)
- libsForQt5.zanshin (plasma5Packages.zanshin)
- lightly-boehs
- lightly-qt
- lomiri.morph-browser
- lomiri.morph-browser.doc
- mellowplayer
- merkaartor
- mindforger
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- nmapsi4
- nordic
- nordic.sddm
- notepadqq
- openboard
- openshot-qt
- openshot-qt.dist
- pageedit
- patray
- patray.dist
- pentobi
- plex-media-player
- psi
- python-qt (python312Packages.python-qt)
- python312Packages.gepetto-gui
- python312Packages.magicgui
- python312Packages.magicgui.dist
- python312Packages.napari-npe2
- python312Packages.napari-npe2.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.pyqt5-stubs
- python312Packages.pyqt5-stubs.dist
- python312Packages.pyside2
- python312Packages.pyside2-tools
- python312Packages.pywebview
- python312Packages.pywebview.dist
- spyder (python312Packages.spyder)
- spyder.dist (python312Packages.spyder.dist)
- python313Packages.foxdot
- python313Packages.foxdot.dist
- python313Packages.gepetto-gui
- python313Packages.gepetto-viewer
- python313Packages.gepetto-viewer-corba
- python313Packages.gepetto-viewer-corba.doc
- python313Packages.gepetto-viewer.bin
- python313Packages.gepetto-viewer.dev
- python313Packages.gepetto-viewer.doc
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist
- python313Packages.pyqt5-stubs
- python313Packages.pyqt5-stubs.dist
- python313Packages.python-qt
- python313Packages.pywebview
- python313Packages.pywebview.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- qmapshack
- qolibri
- qsyncthingtray
- qutebrowser-qt5
- qutebrowser-qt5.dist
- renderdoc
- renderdoc.dev
- renderdoc.doc
- seafile-client
- semantik
- shadps4
- skrooge
- sl1-to-photon
- sl1-to-photon.dist
- sonic-pi
- stremio
- subsurface
- supercollider
- supercollider-with-plugins
- supercollider-with-sc3-plugins
- supercolliderPlugins.sc3-plugins
- supercollider_scel
- tageditor
- teamspeak3
- tellico
- tribler
- vivisect
- vivisect.dist
- wacomtablet
- webmacs
- webmacs.dist
- whatsie
- yacas-gui
- zeal (zeal-qt5)
