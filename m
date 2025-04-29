From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Tue, 29 Apr 2025 23:56:34 +0000
Message-ID: <397036.c2840483320@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2840483320
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to merge this after giving it a spin on the old computer.

Sir, hello!
Am I really need all of it?
```
Version 33340 -> 33341:
  appstream-qt: +6465.9 KiB
  aquamarine: ∅ → 0.8.0, +1814.6 KiB
  baloo: ∅ → 5.116.0, +3240.7 KiB
  breeze-qt5: ∅ → 5.27.11, +79235.9 KiB
  cinnamon-desktop: ∅ → 6.4.1, +1180.6 KiB
  dconf-editor: ∅ → 45.0.1, +3391.7 KiB
  font-util: ∅ → 1.4.1, +228.7 KiB
  frameworkintegration: +1663.8 KiB
  gcc: +10550.8 KiB
  grim: ∅ → 1.4.1, +49.0 KiB
  gtk-layer-shell: ∅ → 0.9.1, +323.5 KiB
  hyprcursor: ∅ → 0.1.12, +449.5 KiB
  hyprgraphics: ∅ → 0.1.3, +213.1 KiB
  hyprland: ∅ → 0.48.1, +63894.9 KiB
  hyprland-qt-support: ∅ → 0.1.0, +662.4 KiB
  hyprland-qtutils: ∅ → 0.1.3, +661.4 KiB
  hyprlang: ∅ → 0.6.1, +271.3 KiB
  hyprutils: ∅ → 0.6.0, +381.6 KiB
  kcmutils: ∅ → 5.116.0, +1210.5 KiB
  kdeclarative: ∅ → 5.116.0, +1537.8 KiB
  kdecoration: ∅ → 5.27.11, +320.0 KiB
  kdelibs4support: ∅ → 5.116.0, +18752.4 KiB
  kdesignerplugin: ∅ → 5.116.0, +112.4 KiB
  kdesu: ∅ → 5.116.0, +338.6 KiB
  kemoticons: ∅ → 5.116.0, +2682.2 KiB
  kfilemetadata: ∅ → 5.116.0, +1419.4 KiB
  kholidays: ∅ → 5.116.0, +1027.6 KiB
  kidletime: ∅ → 5.116.0, +181.9 KiB
  kinit: ∅ → 5.116.0, +852.1 KiB
  kitemmodels: ∅ → 5.116.0, +561.1 KiB
  kjs: ∅ → 5.116.0, +1213.7 KiB
  kjsembed: ∅ → 5.116.0, +2020.3 KiB
  knewstuff: +1230.9 KiB
  knotifyconfig: ∅ → 5.116.0, +441.4 KiB
  kpackage: +192.8 KiB
  kparts: ∅ → 5.116.0, +977.3 KiB
  kpeople: ∅ → 5.116.0, +630.9 KiB
  kpipewire: ∅ → 5.27.11, +414.5 KiB
  kplotting: ∅ → 5.116.0, +141.6 KiB
  kpty: ∅ → 5.116.0, +197.5 KiB
  kquickcharts: ∅ → 5.116.0, +613.0 KiB
  krunner: ∅ → 5.116.0, +523.2 KiB
  kscreenlocker: ∅ → 5.27.11, +1182.3 KiB
  ktexteditor: ∅ → 5.116.0, +14185.7 KiB
  kunitconversion: ∅ → 5.116.0, +10959.6 KiB
  kuserfeedback: ∅ → 1.3.0, +1809.5 KiB
  kwin: ∅ → 5.27.11, +41992.8 KiB
  kxmlrpcclient: ∅ → 5.116.0, +180.6 KiB
  layer-shell-qt: ∅ → 5.27.11, +135.9 KiB
  libXres: ∅ → 1.2.2, +22.7 KiB
  libdbusmenu-lxqt: ∅ → 0.2.0, +408.3 KiB
  libfm-extra: ∅ → 1.3.2, +49.8 KiB
  libfm-qt: ∅ → 2.1.0, +3534.9 KiB
  libgtop: ∅ → 2.41.3, +602.6 KiB
  libhandy: ∅ → 1.8.3, +1492.3 KiB
  libkscreen: ∅ → 5.27.11, +1479.7 KiB
  libksysguard: ∅ → 5.27.11, +8097.1 KiB
  libmatekbd: ∅ → 1.28.0, +841.9 KiB
  libmatemixer: ∅ → 1.28.0, +934.6 KiB
  libmateweather: ∅ → 1.28.0, +115748.4 KiB
  libqaccessibilityclient: +286.7 KiB
  libqtxdg: ∅ → 4.1.0, +623.2 KiB
  libspng: ∅ → 0.7.4, +101.7 KiB
  libwnck: ∅ → 43.2, +2137.7 KiB
  libxcb: +1149.4 KiB
  lxqt-qtplugin: ∅ → 2.1.0, +204.0 KiB
  marco: ∅ → 1.28.1, +6840.5 KiB
  mate-desktop: ∅ → 1.28.2, +3411.8 KiB
  mate-menus: ∅ → 1.28.0, +659.9 KiB
  mate-panel: ∅ → 1.28.4, +14998.0 KiB
  mate-settings-daemon: ∅ → 1.28.0, +3693.4 KiB
  menu-cache: ∅ → 1.1.0, +165.0 KiB
  networkmanager-qt: ∅ → 5.116.0, +2312.0 KiB
  nixos-system-a7: 25.05.20250429.aa3b7a0 → 25.05.20250429.f29c42a
  nss: +62.0 KiB
  pkgconf: ∅ → 2.4.3, +183.5 KiB
  pkgconf-wrapper: ∅ → 2.4.3, +11.4 KiB
  plasma-framework: ∅ → 5.116.0, +8848.9 KiB
  plasma-workspace: ∅ → 5.27.11.1, +63036.9 KiB
  poppler-qt5: ∅ → 24.02.0, +5813.9 KiB
  prison: ∅ → 5.116.0, +268.8 KiB
  python3: +282.3 KiB
  qqc2-desktop-style: ∅ → 5.116.0, +458.3 KiB
  qt3d: ∅ → 5.15.16, +17915.1 KiB
  qtbase: +27419.2 KiB
  qtdeclarative: +7549.0 KiB
  qtgamepad: ∅ → 5.15.16, +344.3 KiB
  qtgraphicaleffects: ∅ → 5.15.16, +583.0 KiB
  qtlocation: ∅ → 5.15.16, +14257.9 KiB
  qtlottie: ∅ → 5.15.16, +416.5 KiB
  qtremoteobjects: ∅ → 5.15.16, +1709.9 KiB
  qtsensors: ∅ → 5.15.16, +1099.9 KiB
  qtsvg: +91.9 KiB
  qtvirtualkeyboard: ∅ → 5.15.16, +5918.1 KiB
  qtwebchannel: ∅ → 5.15.16, +245.4 KiB
  qtwebengine: ∅ → 5.15.18, +230856.6 KiB
  qtxmlpatterns: ∅ → 5.15.16, +5592.4 KiB
  re2: ∅ → 2024-07-02, +596.8 KiB
  sdbus-cpp: ∅ → 2.0.0, +940.6 KiB
  seatd: ∅ → 0.9.1, +81.4 KiB
  slurp: ∅ → 1.5.0, +55.5 KiB
  threadweaver: ∅ → 5.116.0, +265.1 KiB
  tomlplusplus: ∅ → 3.4.0, +1218.2 KiB
  wayland: +42.5 KiB
  webp-pixbuf-loader: ∅ → 0.2.6, +35.2 KiB
  xapp: ∅ → 2.8.8, +1048.0 KiB
  xcb-util-errors: ∅ → 1.0.1, +47.4 KiB
  xdg-desktop-portal-gnome: ∅ → 47.3, +1436.8 KiB
  xdg-desktop-portal-hyprland: ∅ → 1.3.9, +1051.6 KiB
  xdg-desktop-portal-kde: ∅ → 5.27.11, +1941.4 KiB
  xdg-desktop-portal-lxqt: ∅ → 1.1.0, +269.0 KiB
  xdg-desktop-portal-wlr: ∅ → 0.7.1, +140.5 KiB
  xdg-desktop-portal-xapp: ∅ → 1.1.0, +402.3 KiB
  xwayland: +2683.8 KiB
  zoom: 6.3.11.7212 → 6.4.6.1370, 6.4.6.1370-fhsenv, +32467.9 KiB
<<< /run/booted-system
>>> /run/current-system
Version changes:
[C.]  #01  appstream-qt              1.0.4 -> 1.0.4 x2
[C*]  #02  baloo                     6.13.0 -> 5.116.0, 6.13.0
[U*]  #03  fastfetch                 2.41.0, 2.41.0-man -> 2.42.0, 2.42.0-man
[C.]  #04  fix-qt-builtin-paths.sh   <none> -> <none> x2
[C.]  #05  fix-qt-module-paths.sh    <none> -> <none> x2
[C*]  #06  frameworkintegration      5.116.0, 6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #07  gcc                       14.2.1.20250322, 14.2.1.20250322-lib, 14.2.1.20250322-libgcc -> 14.2.1.20250322, 14.2.1.20250322-lib x2, 14.2.1.20250322-libgcc x2, 14.2.1.20250322-man
[C.]  #08  gdk-pixbuf-loaders.cache  <none> -> <none> x2
[C*]  #09  kcmutils                  6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #10  kdeclarative              6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #11  kdecoration               6.3.4 -> 5.27.11, 6.3.4
[C.]  #12  kdesu                     6.13.0 -> 5.116.0, 6.13.0
[C*]  #13  kfilemetadata             6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #14  kholidays                 6.13.0 -> 5.116.0, 6.13.0
[C.]  #15  kidletime                 6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #16  kitemmodels               6.13.0 -> 5.116.0, 6.13.0
[C.]  #17  knewstuff                 5.116.0, 6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #18  knotifyconfig             6.13.0 -> 5.116.0, 6.13.0
[C*]  #19  kpackage                  5.116.0, 6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #20  kparts                    6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #21  kpeople                   6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #22  kpipewire                 6.3.4 -> 5.27.11, 6.3.4
[C.]  #23  kplotting                 6.13.0 -> 5.116.0, 6.13.0
[C.]  #24  kpty                      6.13.0 -> 5.116.0, 6.13.0
[C.]  #25  kquickcharts              6.13.0 -> 5.116.0, 6.13.0
[C*]  #26  krunner                   6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C*]  #27  kscreenlocker             6.3.4 -> 5.27.11, 6.3.4
[C*]  #28  ktexteditor               6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #29  kunitconversion           6.13.0 -> 5.116.0, 6.13.0
[C.]  #30  kuserfeedback             6.13.0 -> 1.3.0, 6.13.0
[C*]  #31  kwin                      6.3.4 -> 5.27.11, 6.3.4
[C.]  #32  layer-shell-qt            6.3.4 -> 5.27.11, 6.3.4
[C*]  #33  libkscreen                6.3.4 -> 5.27.11, 6.3.4
[C*]  #34  libksysguard              6.3.4 -> 5.27.11, 5.27.11-bin, 6.3.4
[C.]  #35  libqaccessibilityclient   0.6.0 -> 0.6.0 x2
[C.]  #36  libxcb                    1.17.0, 1.17.0-dev -> 1.17.0, 1.17.0-dev, 1.17.0-man
[C.]  #37  networkmanager-qt         6.13.0 -> 5.116.0, 6.13.0
[D.]  #38  nixos-system-a7           25.05.20250429.8068b83 -> 25.05.20250429.f29c42a
[C.]  #39  nss                       3.101.2 -> 3.101.2, 3.101.2-man
[C*]  #40  plasma-workspace          6.3.4 -> 5.27.11.1, 6.3.4
[C.]  #41  prison                    6.13.0 -> 5.116.0, 6.13.0
[C*]  #42  python3                   3.11.11, 3.12.9 x2, 3.12.9-env x4 -> 3.11.11, 3.12.9 x2, 3.12.9-env x5
[C*]  #43  qqc2-desktop-style        6.13.0 -> 5.116.0, 5.116.0-bin, 6.13.0
[C.]  #44  qtbase                    5.15.16, 5.15.16-bin, 6.9.0, 6.9.0-dev, 6.9.0-only-plugins-qml -> 5.15.16, 5.15.16-bin, 5.15.16-dev, 6.9.0, 6.9.0-dev, 6.9.0-only-plugins-qml
[C.]  #45  qtdeclarative             5.15.16, 5.15.16-bin, 6.9.0, 6.9.0-dev -> 5.15.16, 5.15.16-bin, 5.15.16-dev, 6.9.0, 6.9.0-dev
[C.]  #46  qtlocation                6.9.0 -> 5.15.16, 5.15.16-bin, 6.9.0
[C.]  #47  qtsensors                 6.9.0 -> 5.15.16, 5.15.16-bin, 6.9.0
[C*]  #48  qtsvg                     5.15.16, 5.15.16-bin, 6.9.0, 6.9.0-dev -> 5.15.16, 5.15.16-bin, 5.15.16-dev, 6.9.0, 6.9.0-dev
[C.]  #49  qtvirtualkeyboard         6.9.0 -> 5.15.16, 6.9.0
[C.]  #50  qtwebchannel              6.9.0 -> 5.15.16, 5.15.16-bin, 6.9.0
[C.]  #51  qtwebengine               6.9.0 -> 5.15.18, 5.15.18-bin, 6.9.0
[C.]  #52  threadweaver              6.13.0 -> 5.116.0, 6.13.0
[C.]  #53  wayland                   1.23.1, 1.23.1-dev -> 1.23.1, 1.23.1-dev, 1.23.1-man
[C*]  #54  xdg-desktop-portal-kde    6.3.4 -> 5.27.11, 6.3.4
[C*]  #55  xwayland                  24.1.6 -> 24.1.6 x2
[U*]  #56  zoom                      6.3.11.7212 -> 6.4.6.1370 x2, 6.4.6.1370-bwrap, 6.4.6.1370-fhsenv-profile, 6.4.6.1370-fhsenv-rootfs, 6.4.6.1370-init
Added packages:
[A.]  #01  aquamarine                   0.8.0
[A.]  #02  breeze-qt5                   5.27.11, 5.27.11-bin
[A.]  #03  cinnamon-desktop             6.4.1
[A.]  #04  dconf-editor                 45.0.1
[A+]  #05  etcd                         3.5.19
[A.]  #06  etcdctl                      3.5.19
[A.]  #07  etcdserver                   3.5.19
[A.]  #08  etcdutl                      3.5.19
[A.]  #09  font-util                    1.4.1
[A.]  #10  grim                         1.4.1
[A.]  #11  gtk-layer-shell              0.9.1
[A.]  #12  hyprcursor                   0.1.12-lib
[A.]  #13  hyprgraphics                 0.1.3
[A.]  #14  hyprland                     0.48.1
[A.]  #15  hyprland-qt-support          0.1.0
[A.]  #16  hyprland-qtutils             0.1.3
[A.]  #17  hyprlang                     0.6.1
[A.]  #18  hyprutils                    0.6.0
[A.]  #19  kdelibs4support              5.116.0
[A.]  #20  kdesignerplugin              5.116.0
[A.]  #21  kemoticons                   5.116.0, 5.116.0-bin
[A.]  #22  kinit                        5.116.0
[A.]  #23  kjs                          5.116.0
[A.]  #24  kjsembed                     5.116.0
[A.]  #25  kxmlrpcclient                5.116.0
[A.]  #26  libXres                      1.2.2
[A.]  #27  libdbusmenu-lxqt             0.2.0
[A.]  #28  libfm-extra                  1.3.2
[A.]  #29  libfm-qt                     2.1.0
[A.]  #30  libgtop                      2.41.3
[A.]  #31  libhandy                     1.8.3
[A.]  #32  libmatekbd                   1.28.0
[A.]  #33  libmatemixer                 1.28.0
[A.]  #34  libmateweather               1.28.0
[A.]  #35  libqtxdg                     4.1.0
[A.]  #36  libspng                      0.7.4
[A.]  #37  libwnck                      43.2
[A.]  #38  lxqt-qtplugin                2.1.0
[A.]  #39  marco                        1.28.1
[A.]  #40  mate-desktop                 1.28.2
[A.]  #41  mate-menus                   1.28.0
[A.]  #42  mate-panel                   1.28.4
[A.]  #43  mate-settings-daemon         1.28.0
[A.]  #44  menu-cache                   1.1.0
[A.]  #45  pkgconf                      2.4.3, 2.4.3-lib
[A.]  #46  pkgconf-wrapper              2.4.3
[A.]  #47  plasma-framework             5.116.0, 5.116.0-bin
[A.]  #48  poppler-qt5                  24.02.0
[A.]  #49  qt3d                         5.15.16, 5.15.16-bin
[A.]  #50  qtgamepad                    5.15.16, 5.15.16-bin
[A.]  #51  qtgraphicaleffects           5.15.16
[A.]  #52  qtlottie                     5.15.16
[A.]  #53  qtremoteobjects              5.15.16
[A.]  #54  qtxmlpatterns                5.15.16
[A.]  #55  re2                          2024-07-02
[A.]  #56  sdbus-cpp                    2.0.0
[A.]  #57  seatd                        0.9.1
[A.]  #58  slurp                        1.5.0
[A.]  #59  tomlplusplus                 3.4.0
[A.]  #60  webp-pixbuf-loader           0.2.6
[A.]  #61  xapp                         2.8.8
[A.]  #62  xcb-util-errors              1.0.1
[A.]  #63  xdg-desktop-portal-gnome     47.3
[A.]  #64  xdg-desktop-portal-hyprland  1.3.9
[A.]  #65  xdg-desktop-portal-lxqt      1.1.0
[A.]  #66  xdg-desktop-portal-wlr       0.7.1
[A.]  #67  xdg-desktop-portal-xapp      1.1.0
Closure size: 2473 -> 2620 (248 paths added, 101 paths removed, delta +147, disk usage +931.6MiB).
```
