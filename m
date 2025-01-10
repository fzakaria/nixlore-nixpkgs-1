From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ddns-updater: disable updates"
Date: Fri, 10 Jan 2025 13:28:38 +0000
Message-ID: <372648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372648
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#334215

Original pr was to disable updates for package as nixpkgs-update was trying to update it to an older version.

Newer versions have now been released, and so automatic updates can be re enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/372648
base-commit: ecaa63471ab4412a9105c077e5cb4161c45fa887
