From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] LXQt: update to version 2.0.0
Date: Thu, 18 Apr 2024 22:12:43 +0000
Message-ID: <305107.c2065415120@nixpkgs.nixlore.dev>
In-Reply-To: <305107@nixpkgs.nixlore.dev>
References: <305107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305107#issuecomment-2065415120
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 305107` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- deepin.deepin-album
- deepin.deepin-camera
- deepin.deepin-clone
- deepin.deepin-image-viewer
- deepin.deepin-screen-recorder
- deepin.image-editor

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  32 packages failed to build:

- deepin.dde-app-services
- deepin.dde-calendar
- deepin.dde-control-center
- deepin.dde-control-center.dev
- deepin.dde-daemon
- deepin.dde-device-formatter
- deepin.dde-dock
- deepin.dde-dock.dev
- deepin.dde-file-manager
- deepin.dde-gsettings-schemas
- deepin.dde-launchpad
- deepin.dde-network-core
- deepin.dde-polkit-agent
- deepin.dde-session
- deepin.dde-session-shell
- deepin.dde-session-shell.dev
- deepin.dde-session-ui
- deepin.dde-widgets
- deepin.deepin-calculator
- deepin.deepin-compressor
- deepin.deepin-draw
- deepin.deepin-editor
- deepin.deepin-movie-reborn
- deepin.deepin-movie-reborn.dev
- deepin.deepin-music
- deepin.deepin-reader
- deepin.deepin-shortcut-viewer
- deepin.deepin-system-monitor
- deepin.deepin-terminal
- deepin.deepin-voice-note
- deepin.dpa-ext-gnomekeyring
- deepin.qt5integration

  54 packages built:

- CuboCore.coreterminal
- deepin.dde-appearance
- deepin.dde-clipboard
- deepin.deepin-picker
- deepin.deepin-screensaver
- deepin.deepin-turbo
- deepin.dtkdeclarative
- deepin.dtkdeclarative.dev
- deepin.dtkdeclarative.doc
- deepin.dtkgui
- deepin.dtkgui.dev
- deepin.dtkgui.doc
- deepin.dtkwidget
- deepin.dtkwidget.dev
- deepin.dtkwidget.doc
- lxqt.compton-conf
- lxqt.libdbusmenu-lxqt
- lxqt.libfm-qt
- lxqt.libfm-qt_1_4
- lxqt.liblxqt
- lxqt.libqtxdg
- lxqt.libqtxdg_3_12
- lxqt.libsysstat
- lxqt.lximage-qt
- lxqt.lxqt-about
- lxqt.lxqt-admin
- lxqt.lxqt-archiver
- lxqt.lxqt-build-tools
- lxqt.lxqt-build-tools_0_13
- lxqt.lxqt-config
- lxqt.lxqt-globalkeys
- lxqt.lxqt-menu-data
- lxqt.lxqt-notificationd
- lxqt.lxqt-openssh-askpass
- lxqt.lxqt-panel
- lxqt.lxqt-policykit
- lxqt.lxqt-powermanagement
- lxqt.lxqt-qtplugin
- lxqt.lxqt-qtplugin_1_4
- lxqt.lxqt-runner
- lxqt.lxqt-session
- lxqt.lxqt-sudo
- lxqt.lxqt-themes
- lxqt.obconf-qt
- lxqt.pavucontrol-qt
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.qlipper
- lxqt.qps
- lxqt.qterminal
- lxqt.qtermwidget
- lxqt.qtxdg-tools
- lxqt.screengrab
- lxqt.xdg-desktop-portal-lxqt
- virt-manager-qt
