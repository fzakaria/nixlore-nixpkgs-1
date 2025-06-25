From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: 3.25 -> 3.26.1
Date: Wed, 25 Jun 2025 22:27:09 +0000
Message-ID: <420033.c3006418587@nixpkgs.nixlore.dev>
In-Reply-To: <420033@nixpkgs.nixlore.dev>
References: <420033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420033#issuecomment-3006418587
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420033`
Commit: `46b273c0984dc046e726cb868315dcefbcb88c39`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- kgeotag
- libsForQt5.marble
- libsForQt5.marble.dev
- zombietrackergps

  :white_check_mark: 71 packages built:

- alfred
- foxtrotgps
- gpredict
- gpredict-unstable
- gpsd
- indi-3rdparty.indi-gpsd
- indi-full
- indi-full-nonfree
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.koi
- kdePackages.kup
- kdePackages.kup.debug
- kdePackages.kup.dev
- kdePackages.kup.devtools
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.marble
- kdePackages.marble.debug
- kdePackages.marble.dev
- kdePackages.marble.devtools
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-sdk
- kdePackages.plasma-sdk.debug
- kdePackages.plasma-sdk.dev
- kdePackages.plasma-sdk.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.plasma5support
- kdePackages.plasma5support.debug
- kdePackages.plasma5support.dev
- kdePackages.plasma5support.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.wacomtablet
- kdePackages.wacomtablet.debug
- kdePackages.wacomtablet.dev
- kdePackages.wacomtablet.devtools
- kstars
- littlenavmap
- mepo
- merkaartor
- phd2
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- utterly-nord-plasma
- viking
- waybar

---

Error logs: `x86_64-linux`

libsForQt5.marble
<pre>  298 |     QT_DEPRECATED_X("Use QDate::startOfDay()") explicit QDateTime(const QDate &);
      |                                                         ^~~~~~~~~
[ 87%] Linking CXX executable MercatorProjectionTest
[ 87%] Linking CXX executable PlacemarkPositionProviderPluginTest
[ 87%] Linking CXX executable MarbleMapTest
[ 87%] Linking CXX executable GnomonicProjectionTest
[ 87%] Linking CXX executable TestTrack
[ 87%] Built target StereographicProjectionTest
[ 87%] Linking CXX executable MapViewWidgetTest
[ 87%] Linking CXX executable PositionTrackingTest
[ 87%] Built target MercatorProjectionTest
[ 87%] Built target MarbleMapTest
[ 87%] Linking CXX executable MarbleWidgetTest
[ 87%] Built target PlacemarkPositionProviderPluginTest
[ 87%] Built target GnomonicProjectionTest
[ 87%] Built target TestTrack
[ 87%] Built target MapViewWidgetTest
[ 88%] Built target PositionTrackingTest
[ 88%] Built target MarbleWidgetTest
make: *** [Makefile:166: all] Error 2</pre>
