From: "Tritlo" <Tritlo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: NixOS manual does not mention that secure boot must be disabled for ISOs to boot
Date: Thu, 12 Sep 2024 06:28:37 +0000
Message-ID: <341310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341310
X-GitHub-Login: Tritlo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to boot the NixOS ISOs, it fails to boot (Framework 13 AMD 7640)

### Steps To Reproduce
Steps to reproduce the behavior:

1. Download NixOS ISO image (Graphical GNOME Intel/AMD or Minimal)
2. Copy to USB drive with Balena Etcher
3. Insert into Laptop USB port and try to boot

### Expected behavior

I expect the OS to boot from the drive

### Additional context

The laptop is completely fresh, the SSD empty.
I later tried with the Ubuntu 24.04.01 ISO, same process with BalenaEtcher, worked fine.

Additionally: it seems that the partition table is wonky. I had to use DiskGenius to be able to use the drive again. Happened both on a 128 Gb USB A drive and a 256 Gb USB C drive (both Kingston)

### Metadata

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341310
