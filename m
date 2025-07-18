From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt6-sip: 13.8.0 -> 13.10.2
Date: Fri, 18 Jul 2025 21:11:37 +0000
Message-ID: <424421.c3090728717@nixpkgs.nixlore.dev>
In-Reply-To: <424421@nixpkgs.nixlore.dev>
References: <424421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424421#issuecomment-3090728717
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 424421`
Commit: `6c7298d549dc62151f669a8eebeab1250731e08b`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- cfclient
- cfclient.dist
- hydrus
- hydrus.doc
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- tribler

  :white_check_mark: 157 packages built:

- activitywatch
- anki
- anki.dist
- anki.doc
- anki.man
- aw-qt
- aw-qt.dist
- backintime (backintime-qt)
- beeref
- beeref.dist
- blockstream-electrs
- calibre
- corrscope
- corrscope.dist
- electrum
- electrum.dist
- exhibit
- f3d
- f3d.man
- f3d_egl
- f3d_egl.man
- firewalld-gui
- frescobaldi
- frescobaldi.dist
- gnss-sdr
- gnuradio
- gnuradioMinimal
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- hifiscan
- hifiscan.dist
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- inspectrum
- ki
- ki.dist
- labelle
- labelle.dist
- lenovo-legion
- lenovo-legion.dist
- leo-editor
- lxqt-panel-profiles
- maestral-gui
- maestral-gui.dist
- manim-slides
- manim-slides.dist
- meteo-qt
- meteo-qt.dist
- mnemosyne
- mnemosyne.dist
- nagstamon
- nagstamon.dist
- nanovna-saver
- nanovna-saver.dist
- opcua-client-gui
- opcua-client-gui.dist
- openusd
- polychromatic
- python312Packages.echo
- python312Packages.echo.dist
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.f3d_egl
- python312Packages.f3d_egl.man
- python312Packages.fmpy
- python312Packages.fmpy.dist
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.guidata
- python312Packages.guidata.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.pglive
- python312Packages.pglive.dist
- python312Packages.plotpy
- python312Packages.plotpy.dist
- python312Packages.pyqt6
- python312Packages.pyqt6-charts
- python312Packages.pyqt6-charts.dist
- python312Packages.pyqt6-sip
- python312Packages.pyqt6-sip.dist
- python312Packages.pyqt6-webengine
- python312Packages.pyqt6-webengine.dev
- python312Packages.pyqt6-webengine.dist
- python312Packages.pyqt6.dev
- python312Packages.pyqt6.dist
- python312Packages.pyqtgraph
- python312Packages.pyqtgraph.dist
- python312Packages.pythonqwt
- python312Packages.pythonqwt.dist
- python312Packages.qpageview
- python312Packages.qpageview.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python313Packages.echo
- python313Packages.echo.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.f3d_egl
- python313Packages.f3d_egl.man
- python313Packages.fmpy
- python313Packages.fmpy.dist
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.guidata
- python313Packages.guidata.dist
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.plotpy
- python313Packages.plotpy.dist
- python313Packages.pyqt6
- python313Packages.pyqt6-charts
- python313Packages.pyqt6-charts.dist
- python313Packages.pyqt6-sip
- python313Packages.pyqt6-sip.dist
- python313Packages.pyqt6-webengine
- python313Packages.pyqt6-webengine.dev
- python313Packages.pyqt6-webengine.dist
- python313Packages.pyqt6.dev
- python313Packages.pyqt6.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.pythonqwt
- python313Packages.pythonqwt.dist
- python313Packages.qpageview
- python313Packages.qpageview.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- qradiolink
- qutebrowser
- qutebrowser.dist
- retext
- retext.dist
- time-decode
- time-decode.dist
- trunk-recorder
- unbook
- veusz
- veusz.dist
- vorta
- vorta.dist
- zapzap
- zapzap.dist

---

Error logs: `x86_64-linux`

hydrus
<pre>test_client_api (hydrus.test.TestClientAPI.TestClientAPI.test_client_api) ... ERROR

======================================================================
ERROR: test_client_api (hydrus.test.TestClientAPI.TestClientAPI.test_client_api)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/csa20zcshsj363nk832gxrq4fvgj79q5-hydrus-627/lib/python3.13/site-packages/hydrus/test/TestClientAPI.py", line 7689, in test_client_api
    self._test_add_files_migrate_files( connection, set_up_permissions )
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/csa20zcshsj363nk832gxrq4fvgj79q5-hydrus-627/lib/python3.13/site-packages/hydrus/test/TestClientAPI.py", line 1214, in _test_add_files_migrate_files
    [ ( ( content_update_package, ), kwargs ) ] = TG.test_controller.GetWrite( 'content_updates' )
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ValueError: not enough values to unpack (expected 1, got 0)

----------------------------------------------------------------------
Ran 1 test in 1.674s

FAILED (errors=1)
This was version 627
Fontconfig error: Cannot load default config file: No such file: (null)</pre>
