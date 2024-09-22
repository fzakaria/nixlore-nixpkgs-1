From: "za3k" <za3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: qr-backup
Date: Sun, 22 Sep 2024 20:59:29 +0000
Message-ID: <343799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343799
X-GitHub-Login: za3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Generate paper backups for Linux. Currently command-line only.

qr-backup takes file(s), and outputs a "paper backup": a printable black-and-white pdf full of QR codes. To back up your file, print the PDF. The pile of paper in your hand is now a backup of the file.

If your file is lost, corrupted, deleted, etc, you can restore from your paper backup. qr-backup reads the [QR barcodes](https://en.wikipedia.org/wiki/QR_code) using your computer's webcam (or scanner) to get your file back.

**Metadata**

* homepage URL: https://github.com/za3k/qr-backup
* source URL: https://github.com/za3k/qr-backup
* license: Public Domain / CC0
* platforms: Linux, Darwin

**One of my users already packaged this as a nix flake.** Maybe it could be included in the magical list of published packages somehow https://github.com/za3k/qr-backup/pull/55 ? I've never used nix.

---

Add a :+1: [reaction] to [issues you find important].

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343799
