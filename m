From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] normcap: 0.4.4 -> 0.5.4
Date: Tue, 09 Jan 2024 19:38:08 +0000
Message-ID: <275063.c1883665933@nixpkgs.nixlore.dev>
In-Reply-To: <275063@nixpkgs.nixlore.dev>
References: <275063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275063#issuecomment-1883665933
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275063` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- normcap
- normcap.dist

'nix log /nix/store/6ywqxk646wqk5fgmfy1qa1k9ik97xaj4-normcap-0.5.2.drv'
```console
$ nix log /nix/store/6ywqxk646wqk5fgmfy1qa1k9ik97xaj4-normcap-0.5.2.drv    
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/6ywqxk646wqk5fgmfy1qa1k9ik97xaj4-normcap-0.5.2.drv^*'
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
* Getting build dependencies for wheel...
* Building wheel...
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.mo
68 of 68 messages (100%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.mo
68 of 68 messages (100%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.mo
Successfully built normcap-0.5.2-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-normcap-0.5.2.drv-0/source/dist /private/tmp/nix-build-normcap-0.5.2.drv-0/source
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
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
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
* Getting build dependencies for wheel...
* Building wheel...
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/ru_RU/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/es_ES/LC_MESSAGES/messages.mo
68 of 68 messages (100%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/de_DE/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/fr_FR/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pl_PL/LC_MESSAGES/messages.mo
68 of 68 messages (100%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/sv_SE/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/uk_UA/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/it_IT/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/hi_IN/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/zh_CN/LC_MESSAGES/messages.mo
6 of 68 messages (8%) translated in /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.po
compiling catalog /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.po to /private/tmp/nix-build-normcap-0.5.2.drv-0/source/normcap/resources/locales/pt_PT/LC_MESSAGES/messages.mo
Successfully built normcap-0.5.2-py3-none-any.whl
Finished creating a wheel...
/private/tmp/nix-build-normcap-0.5.2.drv-0/source/dist /private/tmp/nix-build-normcap-0.5.2.drv-0/source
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
...skipping...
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
/private/tmp/nix-build-normcap-0.5.2.drv-0/source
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
checking for references to /private/tmp/nix-build-normcap-0.5.2.drv-0/ in /nix/store/y46hfvp407x53g7ffrgswmd0mgvpd2y7-normcap-0.5.2...
patching script interpreter paths in /nix/store/y46hfvp407x53g7ffrgswmd0mgvpd2y7-normcap-0.5.2
stripping (with command strip and flags -S) in  /nix/store/y46hfvp407x53g7ffrgswmd0mgvpd2y7-normcap-0.5.2/lib /nix/store/y46hfvp407x53g7ffrgswmd0mgvpd2y7-normcap-0.5.2/bin
checking for references to /private/tmp/nix-build-normcap-0.5.2.drv-0/ in /nix/store/88jiwhzmb6dzh33qnfy8as64aw5sc8yl-normcap-0.5.2-dist...
patching script interpreter paths in /nix/store/88jiwhzmb6dzh33qnfy8as64aw5sc8yl-normcap-0.5.2-dist
Rewriting #!/nix/store/z0nnwdh4p692yvf3qgwgj3bn78w99q6y-python3-3.11.6/bin/python3.11 to #!/nix/store/z0nnwdh4p692yvf3qgwgj3bn78w99q6y-python3-3.11.6
wrapping `/nix/store/y46hfvp407x53g7ffrgswmd0mgvpd2y7-normcap-0.5.2/bin/normcap'...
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
============================= test session starts ==============================
platform darwin -- Python 3.11.6, pytest-7.4.3, pluggy-1.3.0
PySide6 6.6.0 -- Qt runtime 6.6.1 -- Qt compiled 6.6.1
rootdir: /private/tmp/nix-build-normcap-0.5.2.drv-0/source
configfile: pyproject.toml
testpaths: tests
plugins: qt-4.3.1
collecting ... ^Mcollected 321 items / 15 deselected / 306 selected

tests/test_app.py ...../nix/store/5hrvnvlb7bswkyy5v4k6k49xq42hkg12-pytest-check-hook/nix-support/setup-hook: line 53: 78338 Trace/BPT trap: 5       /nix/store/z0nnwdh4p692yvf3qgwgj3bn78w99q6y-python3-3.11.6/bin/python3.11 -m pytest -k "not test_wl>
/nix/store/sf52i9wcklk5i5f2w15p0kng8dq3qqwx-stdenv-darwin/setup: line 1562: pop_var_context: head of shell_variables not a function context
```
