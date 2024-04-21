From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kdePackages.kio` retains references to `-dev` packages
Date: Sun, 21 Apr 2024 14:33:05 +0000
Message-ID: <305632.c2068066217@nixpkgs.nixlore.dev>
In-Reply-To: <305632@nixpkgs.nixlore.dev>
References: <305632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305632#issuecomment-2068066217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need the qt6 plugins for designer?

```
 ➜ nix-locate qt-6/plugins/designer
kdePackages.sonnet.dev                                1 d /nix/store/bxjjzh0kj6l3rzfzcxv0lc40lzjyh2hf-sonnet-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.qttools.out                               1 d /nix/store/plgmikyh60szlhq30n5rphavr9d5406z-qttools-6.6.3/lib/qt-6/plugins/designer
kdePackages.pimcommon.dev                             2 d /nix/store/rvv1hdz5l391inzjfrlyad4mrh7c1yzd-pimcommon-24.02.1-dev/lib/qt-6/plugins/designer
kdePackages.phonon.dev                                1 d /nix/store/5d3wyf4nmjky3lqryy1l2k2pshzfbzmq-phonon-4.12.0-dev/lib/qt-6/plugins/designer
kdePackages.mailcommon.dev                            1 d /nix/store/4lykga70lgy4npykpl92wczfd7n90f97-mailcommon-24.02.1-dev/lib/qt-6/plugins/designer
kdePackages.libkdepim.dev                             1 d /nix/store/g1wxv1ybv6id32xdm1yc71jckfc93pd3-libkdepim-24.02.1-dev/lib/qt-6/plugins/designer
kdePackages.kwidgetsaddons.dev                        1 d /nix/store/ar208wn91y4sppz9higbsz6p0ixawkhw-kwidgetsaddons-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.kxmlgui.dev                               1 d /nix/store/vjkzhrqw2zgqivqdxmr7vcnp8idjsm16-kxmlgui-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.ktextaddons.dev                           2 d /nix/store/5g1cbq74z2i56dhak9m468rib5dlvcc8-ktextaddons-1.5.3-dev/lib/qt-6/plugins/designer
kdePackages.ktextwidgets.dev                          1 d /nix/store/d3ai3rzrjkldph82mb48zizkrssah16a-ktextwidgets-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.kplotting.dev                             1 d /nix/store/56zs2xa6zpmvr1wwszmf7471jisvgp3j-kplotting-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.knewstuff.dev                             1 d /nix/store/zshk66i0gklkjgbq813nacqsiqc33php-knewstuff-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.kitemviews.dev                            1 d /nix/store/g2k3w8zad48vdgb0vn2qvlp7zr26vpmp-kitemviews-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.kiconthemes.dev                           1 d /nix/store/i9ryar70j1g1p5aaxk4gxlbz175wsfny-kiconthemes-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.kio.dev                                   1 d /nix/store/a77p0l8kx1hl0z7yrykmi8kbx1d89klp-kio-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.kcompletion.dev                           1 d /nix/store/k2srsyl6zlk72b7k9wiw8gdh3hyn7h76-kcompletion-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.kconfigwidgets.dev                        1 d /nix/store/ly1aindxs3q7sj8gkjqkdcf1yf1rm5dk-kconfigwidgets-6.0.0-dev/lib/qt-6/plugins/designer
kdePackages.drumstick.out                             1 d /nix/store/6xhlmms457s6hzclmwyyh7mwh9vc2cnr-drumstick-2.9.0/lib/qt-6/plugins/designer
kdePackages.akonadi.dev                               1 d /nix/store/3sg2sp9myrrfmvr4z1m22w95vhjc2xvx-akonadi-24.02.1-dev/lib/qt-6/plugins/designer
```
