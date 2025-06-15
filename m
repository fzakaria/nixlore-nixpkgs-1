From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] rPackages: CRAN and BioC update
Date: Sun, 15 Jun 2025 01:26:35 +0000
Message-ID: <416842.patch.2e555c459212@nixpkgs.nixlore.dev>
In-Reply-To: <416842@nixpkgs.nixlore.dev>
References: <416842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416842/commits/2e555c459212c94760d7aba61486a3ad2981ff18
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.json   |    4 +-
 .../r-modules/bioc-experiment-packages.json   |   21 +-
 pkgs/development/r-modules/bioc-packages.json |  232 +-
 pkgs/development/r-modules/cran-packages.json | 7408 ++++++++++-------
 4 files changed, 4407 insertions(+), 3258 deletions(-)

[nixlore: this patch is 631238 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.json b/pkgs/development/r-modules/bioc-annotation-packages.json
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.json b/pkgs/development/r-modules/bioc-experiment-packages.json
diff --git a/pkgs/development/r-modules/bioc-packages.json b/pkgs/development/r-modules/bioc-packages.json
diff --git a/pkgs/development/r-modules/cran-packages.json b/pkgs/development/r-modules/cran-packages.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/2e555c459212c94760d7aba61486a3ad2981ff18.patch
