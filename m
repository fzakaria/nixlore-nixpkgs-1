From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: move to buildNpmPackage & update to 3.15.0
Date: Thu, 09 Nov 2023 18:52:26 +0000
Message-ID: <266517.patch.508148f5631f@nixpkgs.nixlore.dev>
In-Reply-To: <266517@nixpkgs.nixlore.dev>
References: <266517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266517/commits/508148f5631f846a245b5a433e9b61dd58214326
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrangler/package-lock.json | 7744 ++++++++++++++++++++
 pkgs/by-name/wr/wrangler/package.nix       |   35 +
 pkgs/by-name/wr/wrangler/update.sh         |   20 +
 pkgs/top-level/all-packages.nix            |    2 -
 4 files changed, 7799 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/wr/wrangler/package-lock.json
 create mode 100644 pkgs/by-name/wr/wrangler/package.nix
 create mode 100755 pkgs/by-name/wr/wrangler/update.sh

[nixlore: this patch is 270822 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/wr/wrangler/package-lock.json b/pkgs/by-name/wr/wrangler/package-lock.json
diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
diff --git a/pkgs/by-name/wr/wrangler/update.sh b/pkgs/by-name/wr/wrangler/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/508148f5631f846a245b5a433e9b61dd58214326.patch
