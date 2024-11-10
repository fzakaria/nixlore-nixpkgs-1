From: "boogiewoogit" <boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] proton-ge-bin: Automate switching to new GE-Proton version after update
Date: Sun, 10 Nov 2024 20:54:05 +0000
Message-ID: <355066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355066
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of this package is to automate the downloading/updating of GE-Proton. Since steam only sees the most recent version, every update resets the places where this GE-Proton was selected and we have to reselect the new version manually in the steam UI.

Inspired by https://aur.archlinux.org/packages/proton-ge-custom-bin, this PR changes the version as steam sees it to just be "GE-Proton", so after setting it once in the steam UI, it always points to the most recent version and doesn't have to be changed manually after updates anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/355066
base-commit: 34ed0c9cc1bb45c7cbfda050236282e0023d25fb
