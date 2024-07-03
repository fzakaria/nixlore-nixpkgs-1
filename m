From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/check-nix-format: add python modules
Date: Wed, 03 Jul 2024 15:36:11 +0000
Message-ID: <324367.patch.187a22a8cd2c@nixpkgs.nixlore.dev>
In-Reply-To: <324367@nixpkgs.nixlore.dev>
References: <324367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324367/commits/187a22a8cd2c70d371ef95bf5dbeed3396637832
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/check-nix-format.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
index fc8711a7cd1b..5c67e32d24f0 100644
--- a/.github/workflows/check-nix-format.yml
+++ b/.github/workflows/check-nix-format.yml
@@ -54,6 +54,8 @@ jobs:
           NIX_FMT_PATHS_VSCODE_EXTS: pkgs/applications/editors/vscode/extensions
           NIX_FMT_PATHS_PHP_PACKAGES: pkgs/development/php-packages
           NIX_FMT_PATHS_BUILD_SUPPORT_PHP: pkgs/build-support/php
+          NIX_FMT_PATHS_PYTHON: |-
+            pkgs/development/python-modules
         # Iterate over all environment variables beginning with NIX_FMT_PATHS_.
         run: |
           unformattedPaths=()
