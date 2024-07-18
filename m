From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rPackages: migrate generated code to JSON
Date: Thu, 18 Jul 2024 21:57:57 +0000
Message-ID: <328272.patch.d0dd8b9ff24d@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272/commits/d0dd8b9ff24d707ede81c893fb96af9fbe673195
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |   6242 +
 .../r-modules/bioc-annotation-packages.nix    |   1032 -
 .../r-modules/bioc-experiment-packages.json   |   2727 +
 .../r-modules/bioc-experiment-packages.nix    |    459 -
 pkgs/development/r-modules/bioc-packages.json |  14992 ++
 pkgs/development/r-modules/bioc-packages.nix  |   2466 -
 pkgs/development/r-modules/cran-packages.json | 147212 +++++++++++++++
 pkgs/development/r-modules/cran-packages.nix  |  24027 ---
 pkgs/development/r-modules/default.nix        |     31 +-
 9 files changed, 171197 insertions(+), 27991 deletions(-)
 create mode 100644 pkgs/development/r-modules/bioc-annotation-packages.json
 delete mode 100644 pkgs/development/r-modules/bioc-annotation-packages.nix
 create mode 100644 pkgs/development/r-modules/bioc-experiment-packages.json
 delete mode 100644 pkgs/development/r-modules/bioc-experiment-packages.nix
 create mode 100644 pkgs/development/r-modules/bioc-packages.json
 delete mode 100644 pkgs/development/r-modules/bioc-packages.nix
 create mode 100644 pkgs/development/r-modules/cran-packages.json
 delete mode 100644 pkgs/development/r-modules/cran-packages.nix

[nixlore: this patch is 11362477 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d0dd8b9ff24d707ede81c893fb96af9fbe673195.patch
