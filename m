From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth is broken after update
Date: Mon, 01 Apr 2024 16:51:45 +0000
Message-ID: <300737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300737
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
# dmesg | grep -i blue
[    5.618776] Bluetooth: Core ver 2.22
[    5.618794] NET: Registered PF_BLUETOOTH protocol family
[    5.618796] Bluetooth: HCI device and connection manager initialized
[    5.618802] Bluetooth: HCI socket layer initialized
[    5.618804] Bluetooth: L2CAP socket layer initialized
[    5.618808] Bluetooth: SCO socket layer initialized
[    7.619871] Bluetooth: BNEP (Ethernet Emulation) ver 1.3
[    7.619878] Bluetooth: BNEP socket layer initialized
[    7.934245] Bluetooth: hci0: Reading Intel version command failed (-110)
[    7.934246] Bluetooth: hci0: command 0xfc05 tx timeout
# bluetoothctl show
No default controller available
# uname -a
Linux nixos 6.8.2 #1-NixOS SMP PREEMPT_DYNAMIC Tue Mar 26 22:23:34 UTC 2024 x86_64 GNU/Linux
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Update the system

### Expected behavior
Bluetooth should work.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.2, NixOS, 24.05 (Uakari), 24.05.20240329.d8fe5e6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.0`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/store/cb1gs888vfqxawvc65q1dk6jzbayh3wz-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300737
