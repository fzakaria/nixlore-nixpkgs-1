From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanidm: 1.5.0 -> 1.6.0-dev
Date: Wed, 19 Feb 2025 06:15:26 +0000
Message-ID: <383258.patch.d81767140ba0@nixpkgs.nixlore.dev>
In-Reply-To: <383258@nixpkgs.nixlore.dev>
References: <383258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383258/commits/d81767140ba093f05ca638895e77af3565f8696b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/1_5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm/1_5.nix b/pkgs/by-name/ka/kanidm/1_5.nix
index 93afad5ee0f8..cd3c6eda3b2c 100644
--- a/pkgs/by-name/ka/kanidm/1_5.nix
+++ b/pkgs/by-name/ka/kanidm/1_5.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "1.5.0";
-  hash = "sha256-swrqyjA7Wgq17vd+753LDFcXrSFixVNLhTvj1bhG3DU=";
-  cargoHash = "sha256-72IwS8Nk1y6xDH9y8JW2LpbhFWaq0tpORx7JQSCF5/M=";
+  version = "1.6.0-dev";
+  hash = "sha256-kr3FgrZUhNT02cfu8e7V2xwvREZo9qBKzimzAonwxeI=";
+  cargoHash = "sha256-LyyQQtx8/CMhRowVis5D4C1Px/iv2maUa4gpyCary64=";
   patchDir = ./patches/1_5;
 }
