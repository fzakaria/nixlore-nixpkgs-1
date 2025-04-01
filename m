From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add webchannel for darwin so qtpy6-webenige can build
Date: Tue, 01 Apr 2025 01:19:18 +0000
Message-ID: <375088.c2767781944@nixpkgs.nixlore.dev>
In-Reply-To: <375088@nixpkgs.nixlore.dev>
References: <375088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375088#issuecomment-2767781944
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


---
### `aarch64-darwin`

  :fast_forward: 16 packages marked as broken and skipped:

- anki
- anki.dist
- anki.doc
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist
- python313Packages.orange3
- python313Packages.orange3.dist

  :x: 28 packages failed to build:

- electrum
- electrum.dist
- gnuradio
- gnuradioMinimal
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- hydrus
- hydrus.doc
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.pyqtgraph
- python312Packages.pyqtgraph.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- trunk-recorder

  :white_check_mark: 42 packages built:

- leo-editor
- nanovna-saver
- nanovna-saver.dist
- openusd
- python312Packages.echo
- python312Packages.echo.dist
- python312Packages.guidata
- python312Packages.guidata.dist
- python312Packages.plotpy
- python312Packages.plotpy.dist
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.pyqt6
- python312Packages.pyqt6-charts
- python312Packages.pyqt6-charts.dist
- python312Packages.pyqt6-webengine
- python312Packages.pyqt6-webengine.dev
- python312Packages.pyqt6-webengine.dist
- python312Packages.pyqt6.dev
- python312Packages.pyqt6.dist
- python312Packages.pythonqwt
- python312Packages.pythonqwt.dist
- python313Packages.echo
- python313Packages.echo.dist
- python313Packages.guidata
- python313Packages.guidata.dist
- python313Packages.pyqt6
- python313Packages.pyqt6-charts
- python313Packages.pyqt6-charts.dist
- python313Packages.pyqt6-webengine
- python313Packages.pyqt6-webengine.dev
- python313Packages.pyqt6-webengine.dist
- python313Packages.pyqt6.dev
- python313Packages.pyqt6.dist
- python313Packages.pythonqwt
- python313Packages.pythonqwt.dist
- qutebrowser
- qutebrowser.dist
- retext
- retext.dist
- time-decode
- time-decode.dist

---
### `x86_64-darwin`

  :fast_forward: 16 packages marked as broken and skipped:

- anki
- anki.dist
- anki.doc
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist
- python313Packages.orange3
- python313Packages.orange3.dist

  :x: 28 packages failed to build:

- electrum
- electrum.dist
- gnuradio
- gnuradioMinimal
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- hydrus
- hydrus.doc
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.pyqtgraph
- python312Packages.pyqtgraph.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- trunk-recorder

  :white_check_mark: 42 packages built:

- leo-editor
- nanovna-saver
- nanovna-saver.dist
- openusd
- python312Packages.echo
- python312Packages.echo.dist
- python312Packages.guidata
- python312Packages.guidata.dist
- python312Packages.plotpy
- python312Packages.plotpy.dist
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.pyqt6
- python312Packages.pyqt6-charts
- python312Packages.pyqt6-charts.dist
- python312Packages.pyqt6-webengine
- python312Packages.pyqt6-webengine.dev
- python312Packages.pyqt6-webengine.dist
- python312Packages.pyqt6.dev
- python312Packages.pyqt6.dist
- python312Packages.pythonqwt
- python312Packages.pythonqwt.dist
- python313Packages.echo
- python313Packages.echo.dist
- python313Packages.guidata
- python313Packages.guidata.dist
- python313Packages.pyqt6
- python313Packages.pyqt6-charts
- python313Packages.pyqt6-charts.dist
- python313Packages.pyqt6-webengine
- python313Packages.pyqt6-webengine.dev
- python313Packages.pyqt6-webengine.dist
- python313Packages.pyqt6.dev
- python313Packages.pyqt6.dist
- python313Packages.pythonqwt
- python313Packages.pythonqwt.dist
- qutebrowser
- qutebrowser.dist
- retext
- retext.dist
- time-decode
- time-decode.dist
