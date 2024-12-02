From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlify-cli: 12.2.4 -> 17.37.1, migrate to buildNpmPackage
Date: Mon, 02 Dec 2024 17:36:03 +0000
Message-ID: <361160.patch.16ad918cadaf@nixpkgs.nixlore.dev>
In-Reply-To: <361160@nixpkgs.nixlore.dev>
References: <361160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361160/commits/16ad918cadafd560cd5a56244b1eae6e956648e8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4c0227b02a650ef42705057f61bd9b19bf1b1bc8)
---
 .../web/netlify-cli/composition.nix           |    17 -
 pkgs/development/web/netlify-cli/default.nix  |    58 +-
 pkgs/development/web/netlify-cli/generate.sh  |    14 -
 .../web/netlify-cli/netlify-cli.json          |     6 -
 pkgs/development/web/netlify-cli/node-env.nix |   689 -
 .../web/netlify-cli/node-packages.nix         | 11931 ----------------
 pkgs/development/web/netlify-cli/shell.nix    |     7 -
 pkgs/development/web/netlify-cli/update.sh    |    11 -
 8 files changed, 40 insertions(+), 12693 deletions(-)
 delete mode 100644 pkgs/development/web/netlify-cli/composition.nix
 delete mode 100755 pkgs/development/web/netlify-cli/generate.sh
 delete mode 100644 pkgs/development/web/netlify-cli/netlify-cli.json
 delete mode 100644 pkgs/development/web/netlify-cli/node-env.nix
 delete mode 100644 pkgs/development/web/netlify-cli/node-packages.nix
 delete mode 100644 pkgs/development/web/netlify-cli/shell.nix
 delete mode 100755 pkgs/development/web/netlify-cli/update.sh

[nixlore: this patch is 487446 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/web/netlify-cli/composition.nix b/pkgs/development/web/netlify-cli/composition.nix
diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
diff --git a/pkgs/development/web/netlify-cli/generate.sh b/pkgs/development/web/netlify-cli/generate.sh
diff --git a/pkgs/development/web/netlify-cli/netlify-cli.json b/pkgs/development/web/netlify-cli/netlify-cli.json
diff --git a/pkgs/development/web/netlify-cli/node-env.nix b/pkgs/development/web/netlify-cli/node-env.nix
diff --git a/pkgs/development/web/netlify-cli/node-packages.nix b/pkgs/development/web/netlify-cli/node-packages.nix
diff --git a/pkgs/development/web/netlify-cli/shell.nix b/pkgs/development/web/netlify-cli/shell.nix
diff --git a/pkgs/development/web/netlify-cli/update.sh b/pkgs/development/web/netlify-cli/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/16ad918cadafd560cd5a56244b1eae6e956648e8.patch
