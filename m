From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] exiv2: 0.28.1 -> 0.28.2
Date: Tue, 20 Feb 2024 22:02:40 +0000
Message-ID: <289262.r1891674157@nixpkgs.nixlore.dev>
In-Reply-To: <289262@nixpkgs.nixlore.dev>
References: <289262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289262#pullrequestreview-1891674157
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, no new failures.

Result of `nixpkgs-review pr 289262` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- calligra
- cataract
- cataract-unstable
- gimpPlugins.exposureBlend
- gimpPlugins.resynthesizer
- vdrPlugins.xineliboutput

  3 packages failed to build:

- krita
- vkdt
- vkdt-wayland

  209 packages built:

- breath-theme
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- bulk_extractor
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.nemo-fileroller
- cinnamon.nemo-with-extensions
- cinnamon.pix
- darktable
- digikam
- doodle
- dropbox-cli
- dropbox-cli.nautilusExtension
- eiciel
- eiciel.nautilusExtension
- entangle
- exiv2
- exiv2.dev
- exiv2.doc
- exiv2.lib
- exiv2.man
- geeqie
- gegl
- gegl.dev
- gegl.devdoc
- gexiv2
- gexiv2.dev
- gexiv2.devdoc
- gimp (gimpPlugins.gimp)
- gimp-with-plugins
- gimp.dev (gimpPlugins.gimp.dev)
- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gap
- gimpPlugins.gimplensfun
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen
- gnome-photos
- gnome-photos.installedTests
- gnome.file-roller
- gnome.gnome-color-manager
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-terminal
- gnome.nautilus
- gnome.nautilus-python
- gnome.nautilus-python.dev
- gnome.nautilus-python.devdoc
- gnome.nautilus-python.doc
- gnome.nautilus.dev
- gnome.nautilus.devdoc
- gnomeExtensions.gtk4-desktop-icons-ng-ding
- gnunet
- gnunet-gtk
- gpscorrelate
- gramps
- gramps.dist
- gthumb
- haruna
- hdrmerge
- hugin
- kile
- kphotoalbum
- krename
- latte-dock
- libextractor
- libsForQt5.applet-window-appmenu (plasma5Packages.applet-window-appmenu)
- libsForQt5.arianna (plasma5Packages.arianna)
- libsForQt5.baloo (plasma5Packages.baloo)
- libsForQt5.baloo-widgets (plasma5Packages.baloo-widgets)
- libsForQt5.baloo-widgets.dev (plasma5Packages.baloo-widgets.dev)
- libsForQt5.baloo.dev (plasma5Packages.baloo.dev)
- libsForQt5.bismuth (plasma5Packages.bismuth)
- libsForQt5.dolphin (plasma5Packages.dolphin)
- libsForQt5.dolphin-plugins (plasma5Packages.dolphin-plugins)
- libsForQt5.dolphin-plugins.dev (plasma5Packages.dolphin-plugins.dev)
- libsForQt5.dolphin.dev (plasma5Packages.dolphin.dev)
- libsForQt5.dragon (plasma5Packages.dragon)
- libsForQt5.dragon.dev (plasma5Packages.dragon.dev)
- libsForQt5.elisa (plasma5Packages.elisa)
- libsForQt5.elisa.dev (plasma5Packages.elisa.dev)
- libsForQt5.gwenview (plasma5Packages.gwenview)
- libsForQt5.itinerary (plasma5Packages.itinerary)
- libsForQt5.itinerary.dev (plasma5Packages.itinerary.dev)
- libsForQt5.k3b (plasma5Packages.k3b)
- libsForQt5.kde-cli-tools (plasma5Packages.kde-cli-tools)
- libsForQt5.kdegraphics-thumbnailers (plasma5Packages.kdegraphics-thumbnailers)
- libsForQt5.kdenlive (plasma5Packages.kdenlive)
- libsForQt5.kdeplasma-addons (plasma5Packages.kdeplasma-addons)
- libsForQt5.kdev-php (plasma5Packages.kdev-php)
- libsForQt5.kdev-python (plasma5Packages.kdev-python)
- libsForQt5.kdevelop (plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (plasma5Packages.kdevelop-unwrapped)
- libsForQt5.kfilemetadata (plasma5Packages.kfilemetadata)
- libsForQt5.kfilemetadata.bin (plasma5Packages.kfilemetadata.bin)
- libsForQt5.kfilemetadata.dev (plasma5Packages.kfilemetadata.dev)
- libsForQt5.kfind (plasma5Packages.kfind)
- libsForQt5.khotkeys (plasma5Packages.khotkeys)
- libsForQt5.khotkeys.bin (plasma5Packages.khotkeys.bin)
- libsForQt5.khotkeys.dev (plasma5Packages.khotkeys.dev)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- libsForQt5.kio-extras (plasma5Packages.kio-extras)
- libsForQt5.kmenuedit (plasma5Packages.kmenuedit)
- libsForQt5.koko (plasma5Packages.koko)
- libsForQt5.kolourpaint (plasma5Packages.kolourpaint)
- libsForQt5.krohnkite (plasma5Packages.krohnkite)
- libsForQt5.kwin-dynamic-workspaces (plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling (plasma5Packages.kwin-tiling)
- libsForQt5.kzones (plasma5Packages.kzones)
- libsForQt5.libkexiv2 (plasma5Packages.libkexiv2)
- libsForQt5.libkexiv2.dev (plasma5Packages.libkexiv2.dev)
- libsForQt5.mauikit-documents (plasma5Packages.mauikit-documents)
- libsForQt5.mauikit-imagetools (plasma5Packages.mauikit-imagetools)
- libsForQt5.okular (plasma5Packages.okular)
- libsForQt5.parachute (plasma5Packages.parachute)
- libsForQt5.pix (plasma5Packages.pix)
- libsForQt5.plasma-bigscreen (plasma5Packages.plasma-bigscreen)
- libsForQt5.plasma-browser-integration (plasma5Packages.plasma-browser-integration)
- libsForQt5.plasma-desktop (plasma5Packages.plasma-desktop)
- libsForQt5.plasma-disks (plasma5Packages.plasma-disks)
- libsForQt5.plasma-disks.bin (plasma5Packages.plasma-disks.bin)
- libsForQt5.plasma-disks.dev (plasma5Packages.plasma-disks.dev)
- libsForQt5.plasma-mobile (plasma5Packages.plasma-mobile)
- libsForQt5.plasma-remotecontrollers (plasma5Packages.plasma-remotecontrollers)
- libsForQt5.plasma-workspace (plasma5Packages.plasma-workspace)
- libsForQt5.plasma-workspace.dev (plasma5Packages.plasma-workspace.dev)
- libsForQt5.powerdevil (plasma5Packages.powerdevil)
- libsForQt5.shelf (plasma5Packages.shelf)
- libsForQt5.systemsettings (plasma5Packages.systemsettings)
- libsForQt5.systemsettings.bin (plasma5Packages.systemsettings.bin)
- libsForQt5.systemsettings.dev (plasma5Packages.systemsettings.dev)
- libsForQt5.xdg-desktop-portal-kde (plasma5Packages.xdg-desktop-portal-kde)
- lightly-boehs
- lightly-qt
- luminanceHDR
- merkaartor
- monitor
- mythtv
- nautilus-open-any-terminal
- nautilus-open-any-terminal.dist
- nomacs
- nordic
- nordic.sddm
- nufraw
- nufraw-thumbnailer
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-photos
- pantheon.elementary-session-settings
- pantheon.file-roller-contract
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- pdf2djvu
- peruse
- phosh
- phosh-mobile-settings
- photoprism
- photoqt
- phototonic
- pineapple-pictures
- python310Packages.py3exiv2
- python310Packages.py3exiv2.dist
- python311Packages.py3exiv2
- python311Packages.py3exiv2.dist
- qgis
- qgis-ltr
- qimgv
- rapid-photo-downloader
- rapid-photo-downloader.dist
- shotwell
- siril
- taler-exchange
- taler-merchant
- tellico
- toppler
- tracker-miners
- utterly-nord-plasma
- variety
- variety.dist
- viewnior
- viking
- vimiv-qt
- vimiv-qt.dist
- wacomtablet
- wingpanel-indicator-ayatana
- xpano

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
