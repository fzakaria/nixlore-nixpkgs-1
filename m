From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pymdown-extensions
Date: Wed, 16 Oct 2024 09:42:07 +0000
Message-ID: <348996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348996
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python312Packages.pymdown-extensions

### Build log
(lot of TTY control chars here)
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/79x2q2nwpjiglsqc7r0d2a8k302pka6n-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tools/pymdownx_md_render.py
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/mmhzwrriy65nspvqhyr4axv37r75f8v6-pymdown-extensions-pygments-compat.patch
patching file pyproject.toml
patching file tests/test_extensions/test_highlight.py
patching file tests/test_extensions/test_inlinehilite.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4mpymdown_extensions-10.8.1-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pymdown_extensions-10.8.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed pymdown_extensions-10.8.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/lspplkk6pbxqxl4cl2l96gj9mh0shsp1-python3.12-pymdown-extensions-10.8.1
checking for references to /build/ in /nix/store/lspplkk6pbxqxl4cl2l96gj9mh0shsp1-python3.12-pymdown-extensions-10.8.1...
patching script interpreter paths in /nix/store/lspplkk6pbxqxl4cl2l96gj9mh0shsp1-python3.12-pymdown-extensions-10.8.1
stripping (with command strip and flags -S -p) in  /nix/store/lspplkk6pbxqxl4cl2l96gj9mh0shsp1-python3.12-pymdown-extensions-10.8.1/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/di1mv08fjjcfh79lnk6c8la87y9nk9w1-python3.12-pymdown-extensions-10.8.1-dist
checking for references to /build/ in /nix/store/di1mv08fjjcfh79lnk6c8la87y9nk9w1-python3.12-pymdown-extensions-10.8.1-dist...
patching script interpreter paths in /nix/store/di1mv08fjjcfh79lnk6c8la87y9nk9w1-python3.12-pymdown-extensions-10.8.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pymdownx.arithmatex pymdownx.b64 pymdownx.betterem pymdownx.caret pymdownx.critic pymdownx.details pymdownx.emoji pymdownx.escapeall pymdownx.extra pymdownx.highlight pymdownx.inlinehilite pymdownx.keys pymdownx.magiclink pymdownx.mark pymdownx.pathconverter pymdownx.progressbar pymdownx.saneheaders pymdownx.smartsymbols pymdownx.snippets pymdownx.striphtml pymdownx.superfences pymdownx.tabbed pymdownx.tasklist pymdownx.tilde
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.6, pytest-8.3.2, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
[1mcollecting ... [0m[1m
collecting 171 items                                                           [0m[1m
collecting 532 items                                                           [0m[1m
collected 532 items / 1 deselected / 531 selected                              [0m

tests/test_extensions/test_arithmatex.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                      [  1%][0m
tests/test_extensions/test_b64.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                  [  2%][0m
tests/test_extensions/test_betterem.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                            [  3%][0m
tests/test_extensions/test_blocks/test_admonitions.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m       [  6%][0m
tests/test_extensions/test_blocks/test_definition.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m               [  7%][0m
tests/test_extensions/test_blocks/test_details.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m            [  9%][0m
tests/test_extensions/test_blocks/test_general_blocks.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 12%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                                                    [ 16%][0m
tests/test_extensions/test_blocks/test_html.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m          [ 19%][0m
tests/test_extensions/test_blocks/test_legacy_tab.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m            [ 20%][0m
tests/test_extensions/test_blocks/test_tab.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                [ 22%][0m
tests/test_extensions/test_details.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                    [ 25%][0m
tests/test_extensions/test_emoji.py [32m.[0m[32m.[0m[32m                                   [ 25%][0m
tests/test_extensions/test_escapeall.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                             [ 26%][0m
tests/test_extensions/test_highlight.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m   [ 32%][0m
tests/test_extensions/test_inlinehilite.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m         [ 36%][0m
tests/test_extensions/test_keys.py [32m.[0m[32m                                     [ 36%][0m
tests/test_extensions/test_legacy_slugs.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m                        [ 37%][0m
tests/test_extensions/test_magiclink.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m     [ 42%][0m
tests/test_extensions/test_pathconverter.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m [ 48%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[31m                                                        [ 51%][0m
tests/test_extensions/test_saneheaders.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                     [ 53%][0m
tests/test_extensions/test_slugs.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                             [ 54%][0m
tests/test_extensions/test_smartsymbols.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                    [ 56%][0m
tests/test_extensions/test_snippets.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 62%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                        [ 65%][0m
tests/test_extensions/test_striphmtl.py [32m.[0m[31m                                [ 66%][0m
tests/test_extensions/test_superfences.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 71%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                             [ 77%][0m
tests/test_extensions/test_tabbed.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m               [ 80%][0m
tests/test_extensions/test_tabbed_alternate.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m     [ 84%][0m
tests/test_syntax.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 94%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                             [ 96%][0m
tests/test_targeted.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                     [ 99%][0m
tests/test_versions.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                              [100%][0m

=================================== FAILURES ===================================
[31m[1m____________ TestWindowsAbsFileScheme.test_windows_root_conversion _____________[0m

self = <tests.test_extensions.test_pathconverter.TestWindowsAbsFileScheme testMethod=test_windows_root_conversion>

    [0m[94mdef[39;49;00m [92mtest_windows_root_conversion[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
    [90m    [39;49;00m[33m"""Test Windows c:/ Conversion."""[39;49;00m[90m[39;49;00m
        [94mif[39;49;00m util.is_win():[90m[39;49;00m
            [96mself[39;49;00m.check_markdown([90m[39;49;00m
                [33mr[39;49;00m[33m'[39;49;00m[33m![picture](./extensions/_assets/bg.png)[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                [33mr[39;49;00m[33m'[39;49;00m[33m<p><img alt=[39;49;00m[33m"[39;49;00m[33mpicture[39;49;00m[33m"[39;49;00m[33m src=[39;49;00m[33m"[39;49;00m[33mfile:///C:/Some/fake/path/extensions/_assets/bg.png[39;49;00m[33m"[39;49;00m[33m /></p>[39;49;00m[33m'[39;49;00m[90m[39;49;00m
            )[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
>           [96mself[39;49;00m.check_markdown([90m[39;49;00m
                [33mr[39;49;00m[33m'[39;49;00m[33m![picture](./extensions/_assets/bg.png)[39;49;00m[33m'[39;49;00m,[90m[39;49;00m
                [33mr[39;49;00m[33m'[39;49;00m[33m<p><img alt=[39;49;00m[33m"[39;49;00m[33mpicture[39;49;00m[33m"[39;49;00m[33m src=[39;49;00m[33m"[39;49;00m[33mfile:///C[39;49;00m[33m%[39;49;00m[33m3A/Some/fake/path/extensions/_assets/bg.png[39;49;00m[33m"[39;49;00m[33m /></p>[39;49;00m[33m'[39;49;00m[90m[39;49;00m
            )[90m[39;49;00m

[1m[31mtests/test_extensions/test_pathconverter.py[0m:344: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtests/util.py[0m:91: in check_markdown
    [0m[96mself[39;49;00m.assertTrue([95mnot[39;49;00m diff)[90m[39;49;00m
[1m[31mE   AssertionError: False is not true[0m
----------------------------- Captured stdout call -----------------------------
--- Expected
+++ Actual
@@ -1 +1 @@
-<p><img alt="picture" src="file:///C%3A/Some/fake/path/extensions/_assets/bg.png" /></p>+<p><img alt="picture" src="file:C%3A/Some/fake/path/extensions/_assets/bg.png" /></p>
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests/test_extensions/test_pathconverter.py::[1mTestWindowsAbsFileScheme::test_windows_root_conversion[0m - AssertionError: False is not true
[31m================= [31m[1m1 failed[0m, [32m530 passed[0m, [33m1 deselected[0m[31m in 10.78s[0m[31m =================[0m
```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@cpcloud

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11pre690827.5633bcff0c61`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348996
