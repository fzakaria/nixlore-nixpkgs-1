From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: unstable-2023-06-17 -> 23.356.9
Date: Sat, 23 Dec 2023 09:05:23 +0000
Message-ID: <276035.r1795417972@nixpkgs.nixlore.dev>
In-Reply-To: <276035@nixpkgs.nixlore.dev>
References: <276035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276035#pullrequestreview-1795417972
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Only webkitgtk (and its dependants) fail which is normal

Result of `nixpkgs-review pr 276035` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gnomeExtensions.easyScreenCast
- xmonad_log_applet

  22 packages failed to build:

- adapta-gtk-theme
- cinnamon.cinnamon-gsettings-overrides
- gnome-browser-connector
- gnome.gnome-initial-setup
- gnome.gnome-session
- gnome.gnome-session.debug
- gnome.gnome-session.sessions
- gnome.gnome-shell
- gnome.gnome-shell.debug
- gnome.gnome-shell.devdoc
- gnome.gnome-terminal
- gnome.gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- mojave-gtk-theme
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- phosh
- phosh-mobile-settings
- vimix-gtk-themes
- whitesur-gtk-theme

  26 packages built:

- deepin.dde-gsettings-schemas
- deepin.dde-network-core
- deepin.dde-session-shell
- deepin.dde-session-shell.dev
- gnome.gdm
- gnome.gdm.debug
- gnome.gdm.dev
- gnome.gnome-applets
- gnome.gnome-flashback
- gnome.gnome-panel
- gnome.gnome-panel-with-modules
- gnome.gnome-panel.dev
- gnome.gnome-panel.man
- libsForQt5.breeze-plymouth (plasma5Packages.breeze-plymouth)
- lightdm
- lightdm-enso-os-greeter
- lightdm-gtk-greeter
- lightdm-mini-greeter
- lightdm-mobile-greeter
- lightdm-slick-greeter
- lightdm-tiny-greeter
- lightdm.dev
- lightdm_qt
- lightdm_qt.dev
- plymouth
- plymouth.dev

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
