From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] rPackages: CRAN and BioC update
Date: Mon, 27 May 2024 05:12:40 +0000
Message-ID: <315015.patch.2627dd4684ab@nixpkgs.nixlore.dev>
In-Reply-To: <315015@nixpkgs.nixlore.dev>
References: <315015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315015/commits/2627dd4684ab16d1278683b3c72fe1c81e703b18
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  113 +-
 .../r-modules/bioc-experiment-packages.nix    |  863 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 4483 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  | 3978 ++++++++-------
 4 files changed, 4939 insertions(+), 4498 deletions(-)

[nixlore: this patch is 3746882 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2627dd4684ab16d1278683b3c72fe1c81e703b18.patch
