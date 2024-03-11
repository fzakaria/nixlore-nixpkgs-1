From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add nixos option to allow changing sane backend settings
Date: Mon, 11 Mar 2024 15:15:47 +0000
Message-ID: <295008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295008
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Each sane backend has it's own config file, e.g. the sane "airscan" backend [has several options in the airscan.conf that modify the discovery](https://man.archlinux.org/man/extra/sane-airscan/sane-airscan.5.en).
But these settings cannot be changed (except for the `net.conf` file using the NixOS option `hardware.sane.netConf`). Ideally it would be possible to append or replace any of the backend configuration files and not only the net backend configuration.
Replacing would be needed in cases where one wants to remove certain devices from autodetection (some backends list all usb ids that are supported for example), although this is probably a very rare edge case. Appending would already be quite useful.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295008
