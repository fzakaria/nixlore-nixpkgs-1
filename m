From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] rPackages: CRAN and BioC update
Date: Sat, 24 Feb 2024 20:57:20 +0000
Message-ID: <291230.patch.704653725ea8@nixpkgs.nixlore.dev>
In-Reply-To: <291230@nixpkgs.nixlore.dev>
References: <291230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291230/commits/704653725ea8e646f861311d9f509c6bf2fdd49c
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    4 +-
 .../r-modules/bioc-experiment-packages.nix    |   16 +-
 pkgs/development/r-modules/bioc-packages.nix  |  382 +-
 pkgs/development/r-modules/cran-packages.nix  | 5906 +++++++++--------
 4 files changed, 3392 insertions(+), 2916 deletions(-)

[nixlore: this patch is 3459385 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/704653725ea8e646f861311d9f509c6bf2fdd49c.patch
