From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.@immich/cli: replace from immich-cli
Date: Fri, 05 Jan 2024 05:24:02 +0000
Message-ID: <278849.patch.e12b3bf96d99@nixpkgs.nixlore.dev>
In-Reply-To: <278849@nixpkgs.nixlore.dev>
References: <278849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278849/commits/e12b3bf96d9904e1894724ab848cc8978b9621a5
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/aliases.nix    |     2 +-
 .../node-packages/main-programs.nix           |     1 +
 .../node-packages/node-packages.json          |     1 +
 .../node-packages/node-packages.nix           | 12389 +++++++++-------
 pkgs/tools/misc/immich-cli/default.nix        |    27 -
 pkgs/top-level/aliases.nix                    |     1 +
 pkgs/top-level/all-packages.nix               |     2 -
 7 files changed, 7227 insertions(+), 5196 deletions(-)
 delete mode 100644 pkgs/tools/misc/immich-cli/default.nix

[nixlore: this patch is 1046875 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/tools/misc/immich-cli/default.nix b/pkgs/tools/misc/immich-cli/default.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e12b3bf96d9904e1894724ab848cc8978b9621a5.patch
