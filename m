From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/26] rPackages: CRAN and BioC update
Date: Fri, 01 Nov 2024 00:23:26 +0000
Message-ID: <352754.patch.3546c2f64dd8@nixpkgs.nixlore.dev>
In-Reply-To: <352754@nixpkgs.nixlore.dev>
References: <352754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352754/commits/3546c2f64dd884856c1f424bd664f25a971d5b91
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |  1000 +-
 .../r-modules/bioc-experiment-packages.json   |  2094 +-
 pkgs/development/r-modules/bioc-packages.json | 12165 +++++----
 pkgs/development/r-modules/cran-packages.json | 21210 ++++++++++------
 4 files changed, 22052 insertions(+), 14417 deletions(-)

[nixlore: this patch is 3048372 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/3546c2f64dd884856c1f424bd664f25a971d5b91.patch
