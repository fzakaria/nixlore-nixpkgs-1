From: "simaotwx" <simaotwx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-repart: support for multiple disks
Date: Thu, 13 Mar 2025 09:10:25 +0000
Message-ID: <389462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389462
X-GitHub-Login: simaotwx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, it is possible to specify a device here: https://github.com/NixOS/nixpkgs/blob/88a55dffa4d44d294c74c298daf75824dc0aafb5/nixos/modules/system/boot/systemd/repart.nix#L47

However, I don't see how I would specify multiple devices, one config per device.
This limits the ability to create and prepare partitions on multiple disks.

I suggest the module to be changed to accommodate multiple devices, but I currently lack the skill to do it myself.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389462
