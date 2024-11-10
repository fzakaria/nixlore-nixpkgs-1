From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] proton-ge-bin: Automate switching to new GE-Proton version after update
Date: Sun, 10 Nov 2024 17:21:37 +0000
Message-ID: <355020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355020
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of this package is to automate the downloading/updating of GE-Proton. Since steam only sees the most current version, we have to then switch to the new version manually in the steam UI.

Inspired by https://aur.archlinux.org/packages/proton-ge-custom-bin, this changes the version as steam sees it to always just be "GE-Proton", so after setting it once in the steam UI it doesn't have to be changed and automatically points to the most recent version after updates.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/355020
base-commit: ae725bafb39b7e96c39e9769f32600d0081e1361
