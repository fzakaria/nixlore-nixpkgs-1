From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Update rbtools to the latest version 5.2.1"
Date: Sat, 07 Jun 2025 23:59:03 +0000
Message-ID: <414874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414874
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#403396, as this [does not build](https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.rbtools.x86_64-linux).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/414874
base-commit: eb651797afa573818469ab809d00b725457f6039
