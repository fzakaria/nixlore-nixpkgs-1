From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] node-red: move from nodePackages
Date: Mon, 07 Oct 2024 05:44:41 +0000
Message-ID: <347018.patch.b129e21ffda6@nixpkgs.nixlore.dev>
In-Reply-To: <347018@nixpkgs.nixlore.dev>
References: <347018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347018/commits/b129e21ffda636510f39c8314c24dceab8ae41a6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/node-red.nix  |     6 +-
 pkgs/by-name/no/node-red/package-lock.json    | 11921 ++++++++++++++++
 pkgs/by-name/no/node-red/package.nix          |    50 +
 pkgs/by-name/no/node-red/update.sh            |    21 +
 pkgs/development/node-packages/aliases.nix    |     1 +
 .../node-packages/node-packages.json          |     1 -
 .../node-packages/node-packages.nix           |   415 -
 pkgs/development/node-packages/overrides.nix  |     4 -
 8 files changed, 11996 insertions(+), 423 deletions(-)
 create mode 100644 pkgs/by-name/no/node-red/package-lock.json
 create mode 100644 pkgs/by-name/no/node-red/package.nix
 create mode 100755 pkgs/by-name/no/node-red/update.sh

[nixlore: this patch is 536061 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
diff --git a/pkgs/by-name/no/node-red/package-lock.json b/pkgs/by-name/no/node-red/package-lock.json
diff --git a/pkgs/by-name/no/node-red/package.nix b/pkgs/by-name/no/node-red/package.nix
diff --git a/pkgs/by-name/no/node-red/update.sh b/pkgs/by-name/no/node-red/update.sh
diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b129e21ffda636510f39c8314c24dceab8ae41a6.patch
