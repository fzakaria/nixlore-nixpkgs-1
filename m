From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-24.11] fwupd: 1.9.25 -> 2.0.1"
Date: Sun, 24 Nov 2024 14:23:04 +0000
Message-ID: <358721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358721
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#358659.

A breaking change isn't what we want so close to a release. (I should've known better, thought systemd maintainers approved this)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/358721
base-commit: 6281df8ca4d28077ce812276d490cc8b073d5f5b
