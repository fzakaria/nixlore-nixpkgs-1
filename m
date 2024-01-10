From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rPackages: CRAN and BioC update
Date: Wed, 10 Jan 2024 00:57:58 +0000
Message-ID: <279938.patch.41fb6ea81bb8@nixpkgs.nixlore.dev>
In-Reply-To: <279938@nixpkgs.nixlore.dev>
References: <279938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279938/commits/41fb6ea81bb844406e031a06e0a932eaf21f0294
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  122 +-
 .../r-modules/bioc-experiment-packages.nix    |  851 +--
 pkgs/development/r-modules/bioc-packages.nix  | 4463 +++++++--------
 pkgs/development/r-modules/cran-packages.nix  | 4860 +++++++++--------
 4 files changed, 5375 insertions(+), 4921 deletions(-)

[nixlore: this patch is 3971832 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/41fb6ea81bb844406e031a06e0a932eaf21f0294.patch
