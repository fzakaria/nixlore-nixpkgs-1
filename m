From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rPackages tree: bumped CRAN and Bioconductor packages
Date: Fri, 26 Apr 2024 08:21:33 +0000
Message-ID: <306933.patch.3549a5e56783@nixpkgs.nixlore.dev>
In-Reply-To: <306933@nixpkgs.nixlore.dev>
References: <306933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306933/commits/3549a5e56783c87988fdaec4197100d0d97aff60
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  113 +-
 .../r-modules/bioc-experiment-packages.nix    |  863 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 4482 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  | 2829 ++++++-----
 4 files changed, 4302 insertions(+), 3985 deletions(-)

[nixlore: this patch is 3202076 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3549a5e56783c87988fdaec4197100d0d97aff60.patch
