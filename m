From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qt6gtk2: 0.2-unstable-2024-06-22 -> 0.2-unstable-2024-08-14
Date: Wed, 21 Aug 2024 12:39:33 +0000
Message-ID: <336319.patch.c96757ff30dd@nixpkgs.nixlore.dev>
In-Reply-To: <336319@nixpkgs.nixlore.dev>
References: <336319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336319/commits/c96757ff30dd425c4cf12b302e52a4d20a1cb9d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/qt6gtk2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/qt6gtk2/default.nix b/pkgs/tools/misc/qt6gtk2/default.nix
index 1b68739df419..2f0927702a53 100644
--- a/pkgs/tools/misc/qt6gtk2/default.nix
+++ b/pkgs/tools/misc/qt6gtk2/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation {
   pname = "qt6gtk2";
-  version = "0.2-unstable-2024-06-22";
+  version = "0.2-unstable-2024-08-14";
 
   src = fetchFromGitHub {
     owner = "trialuser02";
     repo = "qt6gtk2";
-    rev = "2e8729481649d0a2fd4cc07051daf6134809d2c5";
-    hash = "sha256-j1PFJEGCd2snQ6bAcsmFNrupoZg+ib/08Xs1oJyWyN0=";
+    rev = "b574ba5b59edf5ce220ca304e1d07d75c94d03a2";
+    hash = "sha256-2NzUmcNJBDUJqcBUF4yRO/mDqDf1Up1k9cuMxVUqe60=";
   };
 
   buildInputs = [ gtk2 qtbase ];
