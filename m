From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siyuan: migrate to use pnpm and add missed kernel info
Date: Thu, 06 Jun 2024 18:13:37 +0000
Message-ID: <317802.patch.b52c9d3125c8@nixpkgs.nixlore.dev>
In-Reply-To: <317802@nixpkgs.nixlore.dev>
References: <317802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317802/commits/b52c9d3125c8e5402d74495816fd07eccfb8f3f5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siyuan/package-lock.json | 7762 ----------------------
 pkgs/by-name/si/siyuan/package.nix       |   66 +-
 2 files changed, 46 insertions(+), 7782 deletions(-)
 delete mode 100644 pkgs/by-name/si/siyuan/package-lock.json

[nixlore: this patch is 292352 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/si/siyuan/package-lock.json b/pkgs/by-name/si/siyuan/package-lock.json
diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b52c9d3125c8e5402d74495816fd07eccfb8f3f5.patch
