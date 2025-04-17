From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/61] rPackages: CRAN and BioC update
Date: Thu, 17 Apr 2025 00:49:52 +0000
Message-ID: <399350.patch.7bcd11966b27@nixpkgs.nixlore.dev>
In-Reply-To: <399350@nixpkgs.nixlore.dev>
References: <399350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399350/commits/7bcd11966b27985155f9a989ef9faced3a280aba
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |   220 +-
 .../r-modules/bioc-experiment-packages.json   |  1782 +--
 pkgs/development/r-modules/bioc-packages.json |  9746 +++++++-------
 pkgs/development/r-modules/cran-packages.json | 10863 +++++++++-------
 4 files changed, 12433 insertions(+), 10178 deletions(-)

[nixlore: this patch is 2055743 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/7bcd11966b27985155f9a989ef9faced3a280aba.patch
