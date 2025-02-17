From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "amazon-ec2-metadata-mock: init at 1.13.0"
Date: Mon, 17 Feb 2025 15:28:47 +0000
Message-ID: <382859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382859
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#365690

This package is already packaged under a different name. I missed it.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ec/ec2-metadata-mock/package.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382859
base-commit: 2ef479f1c5e22501dcb757c960968ede5a8a0fbb
