From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove printed 'ls'
Date: Sun, 30 Jun 2024 20:05:06 +0000
Message-ID: <323628.c2198690872@nixpkgs.nixlore.dev>
In-Reply-To: <323628@nixpkgs.nixlore.dev>
References: <323628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323628#issuecomment-2198690872
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 323628` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ossec-server

  175 packages built:

- adapta-gtk-theme
- airstrike
- ansel
- ayatana-indicator-session
- boatswain
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- budgie.budgie-desktop
- budgie.budgie-desktop-with-plugins
- budgie.budgie-gsettings-overrides
- budgie.budgie-session
- budgie.budgie-session.debug
- budgie.magpie
- budgie.magpie.debug
- budgie.magpie.dev
- budgie.magpie.devdoc
- budgiePlugins.budgie-analogue-clock-applet
- budgiePlugins.budgie-user-indicator-redux
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- cinnamon.cinnamon-settings-daemon.dev
- colord
- colord-gtk
- colord-gtk.dev
- colord-gtk.devdoc
- colord-gtk4
- colord-gtk4.dev
- colord-gtk4.devdoc
- colord.dev
- colord.devdoc
- colord.installedTests
- colord.man
- darktable
- diffoscope
- diffoscope.dist
- diffoscope.man
- dwarf-fortress (dwarf-fortress-packages.dwarf-fortress ,dwarf-fortress-packages.dwarf-fortress_50_13)
- dwarf-fortress-packages.dwarf-fortress-full
- dwarf-fortress-packages.dwarf-fortress-original
- dwarf-fortress-packages.dwarf-fortress_0_43_05
- dwarf-fortress-packages.dwarf-fortress_0_44_05
- dwarf-fortress-packages.dwarf-fortress_0_44_09
- dwarf-fortress-packages.dwarf-fortress_0_44_10
- dwarf-fortress-packages.dwarf-fortress_0_44_11
- dwarf-fortress-packages.dwarf-fortress_0_44_12
- dwarf-fortress-packages.dwarf-fortress_0_47_01
- dwarf-fortress-packages.dwarf-fortress_0_47_02
- dwarf-fortress-packages.dwarf-fortress_0_47_04
- dwarf-fortress-packages.dwarf-fortress_0_47_05
- dwarf-fortress-packages.dwarf-fortress_50_10
- dwarf-fortress-packages.dwarf-fortress_50_11
- dwarf-fortress-packages.dwarf-fortress_50_12
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- eolie
- fprintd
- fprintd-tod
- fprintd-tod.devdoc
- fprintd.devdoc
- fwupd
- fwupd.debug
- fwupd.dev
- fwupd.devdoc
- fwupd.installedTests
- fwupd.lib
- fwupd.man
- gnome-browser-connector
- gnome-firmware
- gnome-multi-writer
- gnome.gnome-color-manager
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-disk-utility
- gnome.gnome-session
- gnome.gnome-session.debug
- gnome.gnome-session.sessions
- gnome.gnome-settings-daemon
- gnome.gnome-settings-daemon43 (pantheon.gnome-settings-daemon)
- gnome.gnome-shell
- gnome.gnome-shell.debug
- gnome.gnome-shell.devdoc
- gnome.gnome-software
- gnome.gnome-tweaks
- gnome.mutter
- gnome.mutter.debug
- gnome.mutter.dev
- gnome.mutter.devdoc
- gnome.mutter.man
- gnome.mutter43 (pantheon.mutter)
- gnome.mutter43.debug (pantheon.mutter.debug)
- gnome.mutter43.dev (pantheon.mutter.dev)
- gnome.mutter43.devdoc (pantheon.mutter.devdoc)
- gnome.mutter43.man (pantheon.mutter.man)
- gnome.nixos-gsettings-overrides
- simple-scan (gnome.simple-scan)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gusb
- gusb.bin
- gusb.dev
- gusb.devdoc
- img2pdf (python311Packages.img2pdf)
- img2pdf.dist (python311Packages.img2pdf.dist)
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- libfprint
- libfprint-2-tod1-elan
- libfprint-2-tod1-goodix
- libfprint-2-tod1-goodix-550a
- libfprint-2-tod1-vfs0090
- libfprint-tod
- libfprint-tod.devdoc
- libfprint.devdoc
- libsForQt5.discover (plasma5Packages.discover)
- libsForQt5.kinfocenter (plasma5Packages.kinfocenter)
- manga-cli
- mojave-gtk-theme
- monitor
- nhentai
- nhentai.dist
- ocrmypdf (python311Packages.ocrmypdf)
- ocrmypdf.dist (python311Packages.ocrmypdf.dist)
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.elementary-settings-daemon
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-keyboard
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
- paperless-ngx
- pdfarranger
- pdfarranger.dist
- phoc
- phosh
- phosh-mobile-settings
- photoprism
- python312Packages.img2pdf
- python312Packages.img2pdf.dist
- python312Packages.ocrmypdf
- python312Packages.ocrmypdf.dist
- vimix-gtk-themes
- whitesur-gtk-theme
- wingpanel-indicator-ayatana
- xdg-desktop-portal-gtk
- xfce.xfce4-settings
- xfce.xfce4-settings.dev
- xiccd
