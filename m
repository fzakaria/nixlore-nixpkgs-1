From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt6: build PyQT6.QtTextToSpeech
Date: Mon, 15 Dec 2025 16:00:33 +0000
Message-ID: <365415.r3578972681@nixpkgs.nixlore.dev>
In-Reply-To: <365415@nixpkgs.nixlore.dev>
References: <365415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365415#pullrequestreview-3578972681
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested read aloud menu in calibre's ebook viewer successfully. Some failures in a review run but they don't seem related (eg darwin gnuradio already failing https://hydra.nixos.org/build/314562980)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365415`
Commit: `a48ebe9adac340197520f48e46ee5bed934b46e9`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist

  :x: 3 packages failed to build:

- blockstream-electrs
- openfreebuds
- openfreebuds.dist

  :white_check_mark: 157 packages built:

- aab
- aab.dist
- activitywatch
- anki
- anki.doc
- anki.lib
- anki.man
- ankiAddons.review-heatmap
- aw-qt
- aw-qt.dist
- backintime (backintime-qt)
- beeref
- beeref.dist
- blink-qt
- blink-qt.dist
- calibre
- cfclient
- cfclient.dist
- corrscope
- corrscope.dist
- electrum
- electrum.dist
- exhibit
- f3d
- f3d.man
- firewalld-gui
- git-cola
- git-cola.dist
- git-credential-email
- git-protonmail
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- hydrus
- hydrus.doc
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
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
- novelwriter
- novelwriter.dist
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
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.guidata
- python312Packages.guidata.dist
- python312Packages.pglive
- python312Packages.pglive.dist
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
- python312Packages.pyqtgraph
- python312Packages.pyqtgraph.dist
- python312Packages.pythonqwt
- python312Packages.pythonqwt.dist
- python312Packages.qpageview
- python312Packages.qpageview.dist
- python312Packages.qscintilla-qt6
- python312Packages.qscintilla-qt6.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python313Packages.echo
- python313Packages.echo.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.guidata
- python313Packages.guidata.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.plotpy
- python313Packages.plotpy.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.pyqt6
- python313Packages.pyqt6-charts
- python313Packages.pyqt6-charts.dist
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
- python313Packages.qscintilla-qt6
- python313Packages.qscintilla-qt6.dist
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
- vdu_controls
- vdu_controls.dist
- veusz
- veusz.dist
- vorta
- vorta.dist
- wineasio
- zapzap
- zapzap.dist

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- electrum
- electrum.dist
- gnuradio
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- trunk-recorder

  :white_check_mark: 105 packages built:

- aab
- aab.dist
- anki
- anki.doc
- anki.lib
- anki.man
- ankiAddons.review-heatmap
- beeref
- beeref.dist
- corrscope
- corrscope.dist
- f3d
- git-cola
- git-cola.dist
- git-credential-email
- git-protonmail
- hifiscan
- hifiscan.dist
- hydrus
- hydrus.doc
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- ki
- ki.dist
- leo-editor
- mnemosyne
- mnemosyne.dist
- nanovna-saver
- nanovna-saver.dist
- opcua-client-gui
- opcua-client-gui.dist
- openusd
- python312Packages.echo
- python312Packages.echo.dist
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.f3d
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.guidata
- python312Packages.guidata.dist
- python312Packages.pglive
- python312Packages.pglive.dist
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
- python312Packages.pyqtgraph
- python312Packages.pyqtgraph.dist
- python312Packages.pythonqwt
- python312Packages.pythonqwt.dist
- python312Packages.qpageview
- python312Packages.qpageview.dist
- python312Packages.qscintilla-qt6
- python312Packages.qscintilla-qt6.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python313Packages.echo
- python313Packages.echo.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.f3d
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.guidata
- python313Packages.guidata.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.plotpy
- python313Packages.plotpy.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.pyqt6
- python313Packages.pyqt6-charts
- python313Packages.pyqt6-charts.dist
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
- python313Packages.qscintilla-qt6
- python313Packages.qscintilla-qt6.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- qutebrowser
- qutebrowser.dist
- retext
- retext.dist
- time-decode
- time-decode.dist

---

Error logs: `x86_64-linux`

blockstream-electrs
<pre>  1.39 | I | daemon.Daemon | stopped
test test_electrum ... FAILED

failures:

---- test_electrum stdout ----

thread &#x27;test_electrum&#x27; (10736) panicked at tests/electrum.rs:46:13:
assertion `left == right` failed
  left: None
 right: Some(&quot;0.1&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    test_electrum

test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 13.49s

error: test failed, to rerun pass `--test electrum`</pre>

openfreebuds
<pre> - Adding openfreebuds_qt/utils/mpris/__init__.py -&gt; openfreebuds_qt/utils/mpris/__init__.py
 - Adding openfreebuds_qt/utils/mpris/service.py -&gt; openfreebuds_qt/utils/mpris/service.py
 - Adding openfreebuds_qt/utils/qt_utils.py -&gt; openfreebuds_qt/utils/qt_utils.py
 - Adding openfreebuds_qt/utils/report_tool.py -&gt; openfreebuds_qt/utils/report_tool.py
 - Adding openfreebuds_qt/utils/updater/__init__.py -&gt; openfreebuds_qt/utils/updater/__init__.py
 - Adding openfreebuds_qt/utils/updater/service.py -&gt; openfreebuds_qt/utils/updater/service.py
 - Adding openfreebuds_qt/version_info.py -&gt; openfreebuds_qt/version_info.py
 - Adding openfreebuds-0.17.1.dist-info/RECORD -&gt; openfreebuds-0.17.1.dist-info/RECORD
Successfully built openfreebuds-0.17.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/openfreebuds-0.17.1...OK
Repacking wheel as ./openfreebuds-0.17.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openfreebuds-0.17.1-py3-none-any.whl
  - pillow&lt;12.0.0,&gt;=11.0.0 not satisfied by version 12.0.0</pre>

---

Error logs: `aarch64-darwin`

electrum
<pre>DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 submit_send key=b&#x27;D\xb7\xc6;\xb3\x0bd\xe6&#x27; payload={&#x27;message&#x27;: {&#x27;text&#x27;: b&#x27;no_peer&#x27;}} node_id_or_blinded_path=b&#x27;\x02\xed\xab\xbd\x16\xb4\x1c\x83q\xb9.\xf2\xf0L\x11\x85\xb4\xf0;m\xcdR\xba\x9bx\xd9\xd7\xc8\x9c\x8f&quot;\x11E&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 send_pending_message key=b&#x27;\xab\x06AS\xd6\xf9\xb2]&#x27; payload={&#x27;message&#x27;: {&#x27;text&#x27;: b&#x27;alice_timeout&#x27;}} node_id_or_blinded_path=b&#x27;\x02\xee\xc7$]k},\xcb08\x0b\xfb\xe2\xa3d\x8c\xd7\xa9Be?Z\xa3@\xed\xce\xa1\xf2\x83hf\x19&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 resubmit key=b&#x27;\xab\x06AS\xd6\xf9\xb2]&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 send_pending_message key=b&quot;&#x27;\xc7\xaf\xa30B\x14B&quot; payload={&#x27;message&#x27;: {&#x27;text&#x27;: b&#x27;bob_slow_timeout&#x27;}} node_id_or_blinded_path=b&#x27;\x03$e&gt;\xacCD\x88\x00,\xc0k\xbf\xb7\xf1\x0f\xe1\x89\x91\xe3_\x9f\xe40-\xbe\xa6\xd25=\xc0\xab\x1c&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 resubmit key=b&quot;&#x27;\xc7\xaf\xa30B\x14B&quot;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 send_pending_message key=b&#x27;\x01\x02\x03\x04\x05\x06\x07\x08&#x27; payload={&#x27;message&#x27;: {&#x27;text&#x27;: b&#x27;carol_with_immediate_reply&#x27;}} node_id_or_blinded_path=b&#x27;\x02\x7f1\xeb\xc5F,\x1f\xdc\xe1\xb77\xec\xffR\xd3}u\xde\xa4&lt;\xe1\x1ct\xd2Z\xa2\x97\x16_\xaa \x07&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 resubmit key=b&#x27;\x01\x02\x03\x04\x05\x06\x07\x08&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 send_pending_message key=b&#x27;\x01\x02\x03\x04\x05\x06\x07\t&#x27; payload={&#x27;message&#x27;: {&#x27;text&#x27;: b&#x27;dave_with_slow_reply&#x27;}} node_id_or_blinded_path=b&#x27;\x03,\x0b|\xf9S$\xa0}\x059\x8b$\x01t\xdc\x0c+\xe4D\xd9k\x15\x9a\xa6\xc7\xf7\xb1\xe6hh\t\x91&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 resubmit key=b&#x27;\x01\x02\x03\x04\x05\x06\x07\t&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 expired key=b&#x27;D\xb7\xc6;\xb3\x0bd\xe6&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 expired key=b&#x27;\xab\x06AS\xd6\xf9\xb2]&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 expired key=b&quot;&#x27;\xc7\xaf\xa30B\x14B&quot;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 has result! key=b&#x27;\x01\x02\x03\x04\x05\x06\x07\x08&#x27;
DEBUG    electrum.onion_message.OnionMessageManager:logging.py:240 has result! key=b&#x27;\x01\x02\x03\x04\x05\x06\x07\t&#x27;
DEBUG    electrum.tests.test_onion_message.TestOnionMessageManager:logging.py:240 stopping manager
INFO     electrum.onion_message.OnionMessageManager:logging.py:240 taskgroup stopped.
INFO     electrum.channel_db.ChannelDB:logging.py:240 SQL thread terminated
=========================== short test summary info ============================
FAILED tests/test_onion_message.py::TestOnionMessageManager::test_request_and_reply - electrum.onion_message.Timeout
============= 1 failed, 856 passed, 5 skipped in 164.68s (0:02:44) =============</pre>

Reviewed-by: LunNova <LunNova@users.noreply.github.com>
