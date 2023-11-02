From: "pzant" <pzant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNS3 broken
Date: Thu, 02 Nov 2023 20:41:11 +0000
Message-ID: <265087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265087
X-GitHub-Login: pzant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fatal Python error: Aborted

Current thread 0x00007f2ae6289740 (most recent call first):
  File "/nix/store/462l2rqy1xgnp5pgg4z8v6h1a0rf4shy-python3.10-gns3-gui-2.2.35.1/lib/python3.10/site-packages/gns3/application.py", line 47 in __init__
  File "/nix/store/462l2rqy1xgnp5pgg4z8v6h1a0rf4shy-python3.10-gns3-gui-2.2.35.1/lib/python3.10/site-packages/gns3/main.py", line 231 in main
  File "/nix/store/462l2rqy1xgnp5pgg4z8v6h1a0rf4shy-python3.10-gns3-gui-2.2.35.1/bin/.gns3-wrapped", line 9 in <module>

Extension modules: PyQt5.QtCore, PyQt5.QtGui, PyQt5.QtNetwork, PyQt5.QtWidgets, gns3.qt.QtCore, gns3.qt.QtGui, gns3.qt.QtNetwork, gns3.qt.QtWidgets, PyQt5.QtSvg, gns3.qt.QtSvg, PyQt5.QtWebSockets, gns3.qt.QtWebSockets, psutil._psutil_linux, psutil._psutil_posix, pvectorc, _brotli (total: 16)
Aborted (core dumped)

### Steps To Reproduce
Steps to reproduce the behavior:
1. environment.systemPackages = with pkgs; [  dynamips ubridge  vpcs  gns3-gui gns3-server ];
2. $ gns3

### Expected behavior
Application launch is expected.

### Notify maintainers
@anthonyroussel

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.20231024.04f431f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265087
