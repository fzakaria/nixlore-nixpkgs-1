From: "crftbt" <crftbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tribler Unstable ModuleNotFoundError: No module named 'PyQt5.sip'
Date: Sun, 07 Jul 2024 14:56:30 +0000
Message-ID: <325282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325282
X-GitHub-Login: crftbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The latest version of Tribler in the Unstable branch fails to start.
```
$ tribler 
INFO:__main__:Run Tribler: Namespace(torrent='', core=False, gui_test_mode=False, allow_code_injection=False, trace_exception=False, trace_debug=False, testnet=False, chant_testnet=False, trustchain_testnet=False, tunnel_testnet=False)
INFO:__main__:Root state dir: /home/craft/.Tribler
Traceback (most recent call last):
  File "/nix/store/naj9h3xwri8l8w6qvcbsww71lgz4iwxm-tribler-7.14.0/src/run_tribler.py", line 125, in <module>
    main()
  File "/nix/store/naj9h3xwri8l8w6qvcbsww71lgz4iwxm-tribler-7.14.0/src/run_tribler.py", line 117, in main
    from tribler.gui.start_gui import run_gui
  File "/nix/store/naj9h3xwri8l8w6qvcbsww71lgz4iwxm-tribler-7.14.0/src/tribler/gui/start_gui.py", line 7, in <module>
    from PyQt5.QtCore import QSettings
ModuleNotFoundError: No module named 'PyQt5.sip'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install tribler on unstable branch
2. launch tribler in terminal

### Expected behavior
Expect Tribler to launch.

### Notify maintainers

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11pre647193.9f4128e00b0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325282
