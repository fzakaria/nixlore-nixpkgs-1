From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rPackages: CRAN and BioC update
Date: Mon, 19 Aug 2024 02:03:16 +0000
Message-ID: <335717.patch.13dc2d792d5d@nixpkgs.nixlore.dev>
In-Reply-To: <335717@nixpkgs.nixlore.dev>
References: <335717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335717/commits/13dc2d792d5dc380cd47fe3bd9fddab1198d7c7b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |   382 +-
 .../r-modules/bioc-experiment-packages.json   |   150 +-
 pkgs/development/r-modules/bioc-packages.json |  3630 ++-
 pkgs/development/r-modules/cran-packages.json | 21710 +++++++++-------
 4 files changed, 13683 insertions(+), 12189 deletions(-)

[nixlore: this patch is 4089165 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/13dc2d792d5dc380cd47fe3bd9fddab1198d7c7b.patch
