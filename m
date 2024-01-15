From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyopengl: fix substituteInPlace
Date: Mon, 15 Jan 2024 02:09:17 +0000
Message-ID: <281017.r1820499799@nixpkgs.nixlore.dev>
In-Reply-To: <281017@nixpkgs.nixlore.dev>
References: <281017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281017#pullrequestreview-1820499799
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Failures seem unrelated -- mix of gcc13 errors, python missing dependencies, etc.

Result of `nixpkgs-review pr 281017` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.stytra
- python311Packages.stytra.dist

  15 packages failed to build:

- gnss-sdr
- gnuradio3_9
- gnuradio3_9Packages.grnet
- gnuradio3_9Packages.osmosdr
- gnuradio3_9Packages.osmosdr.dev
- ib-controller
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- linien-gui
- linien-gui.dist
- napari (python311Packages.napari)
- napari.dist (python311Packages.napari.dist)
- python311Packages.enamlx
- python311Packages.enamlx.dist

  44 packages built:

- friture
- friture.dist
- gnuradio
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- mnemosyne
- mnemosyne.dist
- mymcplus
- mymcplus.dist
- opcua-client-gui
- opcua-client-gui.dist
- plots
- plots.dist
- printrun
- printrun.dist
- python311Packages.binwalk-full
- python311Packages.binwalk-full.dist
- python311Packages.openusd
- python311Packages.openusd.doc
- python311Packages.orange-widget-base
- python311Packages.orange-widget-base.dist
- python311Packages.orange3
- python311Packages.orange3.dist
- python311Packages.pyopengl
- python311Packages.pyopengl.dist
- python311Packages.pyqtgraph
- python311Packages.pyqtgraph.dist
- python311Packages.pyrender
- python311Packages.pyrender.dist
- spyder (python311Packages.spyder)
- spyder.dist (python311Packages.spyder.dist)
- python312Packages.pyopengl
- python312Packages.pyopengl.dist
- run-scaled
- steamos-devkit
- steamos-devkit.dist
- tribler
- video2midi
- xpra
- xpra.dist

Reviewed-by: ghost <ghost@users.noreply.github.com>
