From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] normcap: 0.4.4 -> 0.5.4
Date: Wed, 27 Dec 2023 10:41:16 +0000
Message-ID: <275063.c1870179367@nixpkgs.nixlore.dev>
In-Reply-To: <275063@nixpkgs.nixlore.dev>
References: <275063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275063#issuecomment-1870179367
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's weird. On *another* machine I just got this build error and after checking it now doesn't build on the aforementioned machines anymore:
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/8085wav5zkhj8zi4jnk7xakhpf57nncf-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/tests_screengrab/test_utils.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
68 of 68 messages (100%) translated in /build/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.mo
68 of 68 messages (100%) translated in /build/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /build/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.po
compiling catalog /build/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.po to /build/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.mo
[1m[92mSuccessfully built [4mnormcap-0.5.2-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/normcap-0.5.2...OK
Repacking wheel as ./normcap-0.5.2-py3-none-any.whl...creating './normcap-0.5.2-py3-none-any.whl' and adding 'unpacked/normcap-0.5.2' to it
adding 'normcap/__init__.py'
adding 'normcap/__main__.py'
adding 'normcap/app.py'
adding 'normcap/utils.py'
adding 'normcap/clipboard/__init__.py'
adding 'normcap/clipboard/main.py'
adding 'normcap/clipboard/handlers/__init__.py'
adding 'normcap/clipboard/handlers/base.py'
adding 'normcap/clipboard/handlers/pbcopy.py'
adding 'normcap/clipboard/handlers/qtclipboard.py'
adding 'normcap/clipboard/handlers/windll.py'
adding 'normcap/clipboard/handlers/wlclipboard.py'
adding 'normcap/clipboard/handlers/xclip.py'
adding 'normcap/gui/__init__.py'
adding 'normcap/gui/constants.py'
adding 'normcap/gui/downloader.py'
adding 'normcap/gui/introduction.py'
adding 'normcap/gui/language_manager.py'
adding 'normcap/gui/loading_indicator.py'
adding 'normcap/gui/localization.py'
adding 'normcap/gui/menu_button.py'
adding 'normcap/gui/models.py'
adding 'normcap/gui/notification.py'
adding 'normcap/gui/resources.py'
adding 'normcap/gui/settings.py'
adding 'normcap/gui/system_info.py'
adding 'normcap/gui/tray.py'
adding 'normcap/gui/update_check.py'
adding 'normcap/gui/utils.py'
adding 'normcap/gui/window.py'
adding 'normcap/ocr/__init__.py'
adding 'normcap/ocr/enhance.py'
adding 'normcap/ocr/magic.py'
adding 'normcap/ocr/models.py'
adding 'normcap/ocr/recognize.py'
adding 'normcap/ocr/tesseract.py'
adding 'normcap/ocr/magics/__init__.py'
adding 'normcap/ocr/magics/base_magic.py'
adding 'normcap/ocr/magics/email_magic.py'
adding 'normcap/ocr/magics/multi_line_magic.py'
adding 'normcap/ocr/magics/paragraph_magic.py'
adding 'normcap/ocr/magics/single_line_magic.py'
adding 'normcap/ocr/magics/url_magic.py'
adding 'normcap/ocr/magics/url_utils.py'
adding 'normcap/resources/README.md'
adding 'normcap/resources/__init__.py'
adding 'normcap/resources/icons/normcap.png'
adding 'normcap/resources/icons/notification.png'
adding 'normcap/resources/icons/parse.png'
adding 'normcap/resources/icons/raw.png'
adding 'normcap/resources/icons/resources.qrc'
adding 'normcap/resources/icons/settings.png'
adding 'normcap/resources/icons/tray.png'
adding 'normcap/resources/icons/tray_done.png'
adding 'normcap/resources/icons/tray_processing.png'
adding 'normcap/resources/images/darwin-intro-1.png'
adding 'normcap/resources/images/darwin-intro-2.png'
adding 'normcap/resources/images/darwin-intro-3.png'
adding 'normcap/resources/images/darwin-intro-4.png'
adding 'normcap/resources/images/linux-intro-1.png'
adding 'normcap/resources/images/linux-intro-2.png'
adding 'normcap/resources/images/linux-intro-3.png'
adding 'normcap/resources/images/linux-intro-4.png'
adding 'normcap/resources/images/win32-intro-1.png'
adding 'normcap/resources/images/win32-intro-2.png'
adding 'normcap/resources/images/win32-intro-3.png'
adding 'normcap/resources/images/win32-intro-4.png'
adding 'normcap/resources/locales/README.md'
adding 'normcap/resources/locales/de_DE/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/es_ES/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/fr_FR/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/hi_IN/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/it_IT/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/pl_PL/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/pt_PT/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/ru_RU/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/sv_SE/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/uk_UA/LC_MESSAGES/messages.mo'
adding 'normcap/resources/locales/zh_CN/LC_MESSAGES/messages.mo'
adding 'normcap/resources/tessdata/.keep'
adding 'normcap/resources/tessdata/LICENSE.txt'
adding 'normcap/resources/tessdata/README.txt'
adding 'normcap/screengrab/__init__.py'
adding 'normcap/screengrab/dbus_portal.py'
adding 'normcap/screengrab/dbus_shell.py'
adding 'normcap/screengrab/exceptions.py'
adding 'normcap/screengrab/grim.py'
adding 'normcap/screengrab/main.py'
adding 'normcap/screengrab/permissions.py'
adding 'normcap/screengrab/qt.py'
adding 'normcap/screengrab/utils.py'
adding 'normcap-0.5.2.dist-info/licenses/LICENSE'
adding 'normcap-0.5.2.dist-info/METADATA'
adding 'normcap-0.5.2.dist-info/WHEEL'
adding 'normcap-0.5.2.dist-info/entry_points.txt'
adding 'normcap-0.5.2.dist-info/RECORD'
OK
/build/source
Finished executing pypaBuildPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed normcap-0.5.2-py3-none-any.whl
Finished executing pypaInstallPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "glibPreFixupPhase" }
Running phase: glibPreFixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/j4a0ynm3l36sbzgfffzbd55bf00rva8g-normcap-0.5.2
checking for references to /build/ in /nix/store/j4a0ynm3l36sbzgfffzbd55bf00rva8g-normcap-0.5.2...
patching script interpreter paths in /nix/store/j4a0ynm3l36sbzgfffzbd55bf00rva8g-normcap-0.5.2
stripping (with command strip and flags -S -p) in  /nix/store/j4a0ynm3l36sbzgfffzbd55bf00rva8g-normcap-0.5.2/lib /nix/store/j4a0ynm3l36sbzgfffzbd55bf00rva8g-normcap-0.5.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/5daw29ha297rd6pl1xbsiq7l62w1scc1-normcap-0.5.2-dist
checking for references to /build/ in /nix/store/5daw29ha297rd6pl1xbsiq7l62w1scc1-normcap-0.5.2-dist...
patching script interpreter paths in /nix/store/5daw29ha297rd6pl1xbsiq7l62w1scc1-normcap-0.5.2-dist
Rewriting #!/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11 to #!/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6
wrapping `/nix/store/j4a0ynm3l36sbzgfffzbd55bf00rva8g-normcap-0.5.2/bin/normcap'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Running phase: pytestCheckPhase
Executing pytestCheckPhase
_XSERVTransmkdir: ERROR: euid != 0,directory /tmp/.X11-unix will not be created.
The XKEYBOARD keymap compiler (xkbcomp) reports:
> Warning:          Could not resolve keysym XF86CameraAccessEnable
> Warning:          Could not resolve keysym XF86CameraAccessDisable
> Warning:          Could not resolve keysym XF86CameraAccessToggle
> Warning:          Could not resolve keysym XF86NextElement
> Warning:          Could not resolve keysym XF86PreviousElement
> Warning:          Could not resolve keysym XF86AutopilotEngageToggle
> Warning:          Could not resolve keysym XF86MarkWaypoint
> Warning:          Could not resolve keysym XF86Sos
> Warning:          Could not resolve keysym XF86NavChart
> Warning:          Could not resolve keysym XF86FishingChart
> Warning:          Could not resolve keysym XF86SingleRangeRadar
> Warning:          Could not resolve keysym XF86DualRangeRadar
> Warning:          Could not resolve keysym XF86RadarOverlay
> Warning:          Could not resolve keysym XF86TraditionalSonar
> Warning:          Could not resolve keysym XF86ClearvuSonar
> Warning:          Could not resolve keysym XF86SidevuSonar
> Warning:          Could not resolve keysym XF86NavInfo
Errors from xkbcomp are not fatal to the X server
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.11.6, pytest-7.4.3, pluggy-1.3.0
PySide6 6.6.0 -- Qt runtime 6.6.1 -- Qt compiled 6.6.1
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: qt-4.2.0, xvfb-3.0.0
[1mcollecting ... [0m[1m
collected 342 items / 8 deselected / 334 selected                              [0m

tests/test_app.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                                [  2%][0m
tests/test_main.py [32m.[0m[33m                                                     [  2%][0m
tests/test_utils.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                               [  8%][0m
tests/integration/test_normcap.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0mFatal Python error: Segmentation fault

Current thread 0x00007ffff7eb7740 (most recent call first):
  File "/nix/store/qkg49mhfmax01nmq5w0x5g1c7cjmjjcg-python3.11-pytest-qt-4.2.0/lib/python3.11/site-packages/pytestqt/qtbot.py", line 713 in mouseRelease
  File "/build/source/tests/conftest.py", line 241 in _select_region
  File "/build/source/tests/integration/test_normcap.py", line 26 in test_normcap_ocr_testcases
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py", line 194 in pytest_pyfunc_call
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py", line 1792 in runtest
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 169 in pytest_runtest_call
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 262 in <lambda>
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 261 in call_runtest_hook
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 222 in call_and_report
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 133 in runtestprotocol
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 114 in pytest_runtest_protocol
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/main.py", line 350 in pytest_runtestloop
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/main.py", line 325 in _main
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/main.py", line 271 in wrap_session
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/main.py", line 318 in pytest_cmdline_main
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77 in _multicall
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115 in _hookexec
  File "/nix/store/wbphc7m4dc2zyqc8fm584kxxi0qbplar-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493 in __call__
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/config/__init__.py", line 169 in main
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/config/__init__.py", line 192 in console_main
  File "/nix/store/nkk6s4yh6lx94xdbkwvqygrm4dpm4rgr-python3.11-pytest-7.4.3/lib/python3.11/site-packages/pytest/__main__.py", line 5 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: xxsubtype, shiboken6.Shiboken, PySide6.QtCore, PySide6.QtGui, PySide6.QtWidgets, PySide6.QtNetwork, PySide6.QtDBus, PySide6.QtTest (total: 8)
/nix/store/dy3zdx1gvhvc6vv73axj8axm209nby7v-pytest-check-hook/nix-support/setup-hook: line 53:   571 Segmentation fault      (core dumped) /nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin/python3.11 -m pytest -k "not test_wl_copy and not test_update_checker_triggers_checked_signal and not test_urls_reachable and not test_synchronized_capture" --ignore="tests/tests_gui/test_downloader.py" --ignore="tests/tests_gui/test_language_manager.py"
/nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 1553: pop_var_context: head of shell_variables not a function context
```
