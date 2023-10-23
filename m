From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rPackages: CRAN and BioC update
Date: Mon, 23 Oct 2023 22:52:32 +0000
Message-ID: <263039.patch.af63e7a15daf@nixpkgs.nixlore.dev>
In-Reply-To: <263039@nixpkgs.nixlore.dev>
References: <263039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263039/commits/af63e7a15daf283b4ce634006b3767f9c0eb0c58
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    9 +-
 .../r-modules/bioc-experiment-packages.nix    |    6 +-
 pkgs/development/r-modules/bioc-packages.nix  |  206 +-
 pkgs/development/r-modules/cran-packages.nix  | 6701 +++++++++--------
 4 files changed, 3694 insertions(+), 3228 deletions(-)

[nixlore: this patch is 3554464 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/af63e7a15daf283b4ce634006b3767f9c0eb0c58.patch
