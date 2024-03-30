From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: 1.7.3 -> 1.7.4
Date: Sat, 30 Mar 2024 13:38:09 +0000
Message-ID: <300240.patch.10c0931872d7@nixpkgs.nixlore.dev>
In-Reply-To: <300240@nixpkgs.nixlore.dev>
References: <300240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300240/commits/10c0931872d7055bbca97b3b715626dec35c34c2
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ve/vencord/package-lock.json | 5598 ++++++++++++++++++++
 pkgs/by-name/ve/vencord/package.nix       |   65 +
 pkgs/by-name/ve/vencord/update.sh         |   24 +
 pkgs/misc/vencord/default.nix             |   65 -
 pkgs/misc/vencord/package-lock.json       | 5605 ---------------------
 pkgs/misc/vencord/update.sh               |   24 -
 pkgs/top-level/all-packages.nix           |    4 +-
 7 files changed, 5688 insertions(+), 5697 deletions(-)
 create mode 100644 pkgs/by-name/ve/vencord/package-lock.json
 create mode 100644 pkgs/by-name/ve/vencord/package.nix
 create mode 100755 pkgs/by-name/ve/vencord/update.sh
 delete mode 100644 pkgs/misc/vencord/default.nix
 delete mode 100644 pkgs/misc/vencord/package-lock.json
 delete mode 100755 pkgs/misc/vencord/update.sh

[nixlore: this patch is 489009 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ve/vencord/package-lock.json b/pkgs/by-name/ve/vencord/package-lock.json
diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
diff --git a/pkgs/by-name/ve/vencord/update.sh b/pkgs/by-name/ve/vencord/update.sh
diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
diff --git a/pkgs/misc/vencord/package-lock.json b/pkgs/misc/vencord/package-lock.json
diff --git a/pkgs/misc/vencord/update.sh b/pkgs/misc/vencord/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/10c0931872d7055bbca97b3b715626dec35c34c2.patch
