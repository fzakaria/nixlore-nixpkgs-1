From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon: fix build on darwin
Date: Tue, 12 Dec 2023 14:48:47 +0000
Message-ID: <273688.c1852183694@nixpkgs.nixlore.dev>
In-Reply-To: <273688@nixpkgs.nixlore.dev>
References: <273688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273688#issuecomment-1852183694
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 273688` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  64 packages marked as broken and skipped:

- ajour
- colloid-kde
- graphite-kde-theme
- kaffeine
- kphotoalbum
- krunner-pass
- krunner-translator
- latte-dock
- layan-kde
- libsForQt5.alkimia
- libsForQt5.arianna
- libsForQt5.bismuth
- libsForQt5.falkon
- libsForQt5.kdelibs4support
- libsForQt5.kdelibs4support.dev
- libsForQt5.kpurpose
- libsForQt5.kpurpose.bin
- libsForQt5.kpurpose.dev
- libsForQt5.krohnkite
- libsForQt5.krunner
- libsForQt5.krunner.bin
- libsForQt5.krunner.dev
- libsForQt5.kwin-dynamic-workspaces
- libsForQt5.kwin-tiling
- libsForQt5.kzones
- libsForQt5.parachute
- libsForQt5.plasma-applet-caffeine-plus
- libsForQt5.plasma-framework
- libsForQt5.plasma-framework.bin
- libsForQt5.plasma-framework.dev
- libsForQt5.tokodon
- lightly-boehs
- lightly-qt
- ludusavi
- maia-icon-theme
- nordic
- nordic.sddm
- plasma-pass
- plasma5Packages.alkimia
- plasma5Packages.arianna
- plasma5Packages.bismuth
- plasma5Packages.falkon
- plasma5Packages.kdelibs4support
- plasma5Packages.kdelibs4support.dev
- plasma5Packages.kpurpose
- plasma5Packages.kpurpose.bin
- plasma5Packages.kpurpose.dev
- plasma5Packages.krohnkite
- plasma5Packages.krunner
- plasma5Packages.krunner.bin
- plasma5Packages.krunner.dev
- plasma5Packages.kwin-dynamic-workspaces
- plasma5Packages.kwin-tiling
- plasma5Packages.kzones
- plasma5Packages.parachute
- plasma5Packages.plasma-applet-caffeine-plus
- plasma5Packages.plasma-framework
- plasma5Packages.plasma-framework.bin
- plasma5Packages.plasma-framework.dev
- plasma5Packages.tokodon
- qogir-kde
- utterly-nord-plasma
- virt-manager-qt
- whitesur-kde

  3 packages failed to build:

- ktailctl
- quassel
- quasselClient

  52 packages built:

- krename
- libsForQt5.frameworkintegration (plasma5Packages.frameworkintegration)
- libsForQt5.frameworkintegration.bin (plasma5Packages.frameworkintegration.bin)
- libsForQt5.frameworkintegration.dev (plasma5Packages.frameworkintegration.dev)
- libsForQt5.kactivities (plasma5Packages.kactivities)
- libsForQt5.kactivities.bin (plasma5Packages.kactivities.bin)
- libsForQt5.kactivities.dev (plasma5Packages.kactivities.dev)
- libsForQt5.kcmutils (plasma5Packages.kcmutils)
- libsForQt5.kcmutils.bin (plasma5Packages.kcmutils.bin)
- libsForQt5.kcmutils.dev (plasma5Packages.kcmutils.dev)
- libsForQt5.kdav (plasma5Packages.kdav)
- libsForQt5.kdav.dev (plasma5Packages.kdav.dev)
- libsForQt5.kdeclarative (plasma5Packages.kdeclarative)
- libsForQt5.kdeclarative.bin (plasma5Packages.kdeclarative.bin)
- libsForQt5.kdeclarative.dev (plasma5Packages.kdeclarative.dev)
- libsForQt5.kdesignerplugin (plasma5Packages.kdesignerplugin)
- libsForQt5.kdesignerplugin.bin (plasma5Packages.kdesignerplugin.bin)
- libsForQt5.kdesignerplugin.dev (plasma5Packages.kdesignerplugin.dev)
- libsForQt5.khtml (plasma5Packages.khtml)
- libsForQt5.khtml.bin (plasma5Packages.khtml.bin)
- libsForQt5.khtml.dev (plasma5Packages.khtml.dev)
- libsForQt5.kinit (plasma5Packages.kinit)
- libsForQt5.kinit.dev (plasma5Packages.kinit.dev)
- libsForQt5.kio (plasma5Packages.kio)
- libsForQt5.kio.dev (plasma5Packages.kio.dev)
- libsForQt5.kmediaplayer (plasma5Packages.kmediaplayer)
- libsForQt5.kmediaplayer.bin (plasma5Packages.kmediaplayer.bin)
- libsForQt5.kmediaplayer.dev (plasma5Packages.kmediaplayer.dev)
- libsForQt5.knewstuff (plasma5Packages.knewstuff)
- libsForQt5.knewstuff.bin (plasma5Packages.knewstuff.bin)
- libsForQt5.knewstuff.dev (plasma5Packages.knewstuff.dev)
- libsForQt5.knotifications (plasma5Packages.knotifications)
- libsForQt5.knotifications.bin (plasma5Packages.knotifications.bin)
- libsForQt5.knotifications.dev (plasma5Packages.knotifications.dev)
- libsForQt5.knotifyconfig (plasma5Packages.knotifyconfig)
- libsForQt5.knotifyconfig.dev (plasma5Packages.knotifyconfig.dev)
- libsForQt5.kparts (plasma5Packages.kparts)
- libsForQt5.kparts.bin (plasma5Packages.kparts.bin)
- libsForQt5.kparts.dev (plasma5Packages.kparts.dev)
- libsForQt5.kross (plasma5Packages.kross)
- libsForQt5.kross.bin (plasma5Packages.kross.bin)
- libsForQt5.kross.dev (plasma5Packages.kross.dev)
- libsForQt5.ktexteditor (plasma5Packages.ktexteditor)
- libsForQt5.ktexteditor.bin (plasma5Packages.ktexteditor.bin)
- libsForQt5.ktexteditor.dev (plasma5Packages.ktexteditor.dev)
- libsForQt5.kwallet (plasma5Packages.kwallet)
- libsForQt5.kwallet.bin (plasma5Packages.kwallet.bin)
- libsForQt5.kwallet.dev (plasma5Packages.kwallet.dev)
- libsForQt5.kxmlrpcclient (plasma5Packages.kxmlrpcclient)
- libsForQt5.kxmlrpcclient.dev (plasma5Packages.kxmlrpcclient.dev)
- libsForQt5.phonon (plasma5Packages.phonon)
- libsForQt5.phonon.dev (plasma5Packages.phonon.dev)
