From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 129.0.2792.65 -> 129.0.2792.79
Date: Wed, 09 Oct 2024 06:51:13 +0000
Message-ID: <347430.patch.0bbe40f3ee6b@nixpkgs.nixlore.dev>
In-Reply-To: <347430@nixpkgs.nixlore.dev>
References: <347430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347430/commits/0bbe40f3ee6b72654af5bc2015d20434c40d5e19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index 5721c6e616b9..ebdc50b7511f 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -1,20 +1,20 @@
 {
   beta = import ./browser.nix {
     channel = "beta";
-    version = "130.0.2849.5";
+    version = "130.0.2849.27";
     revision = "1";
-    hash = "sha256-chvB84+zu6/xgRHyUk33aicc44QJLxxdOOu0ngqmsFM=";
+    hash = "sha256-LTHkKsgMKdY4ENhM+lMuUOaXIjkDa/7GPJ2p40L1x+c=";
   };
   dev = import ./browser.nix {
     channel = "dev";
-    version = "130.0.2849.1";
+    version = "131.0.2875.0";
     revision = "1";
-    hash = "sha256-JObqtaaUR6J4rZ90WWw7Ku5Ntl/QBWHo23T7Ohu5p1s=";
+    hash = "sha256-SREXT8ZsAhcDyPuTtolLrVO2fGX1ZfzifMwZS46Z+g8=";
   };
   stable = import ./browser.nix {
     channel = "stable";
-    version = "129.0.2792.65";
+    version = "129.0.2792.79";
     revision = "1";
-    hash = "sha256-xuCtHptE2CG4aiY7gu2sWW3Km4qfB0E/L/PBACIaKOc=";
+    hash = "sha256-z3U8kFuDhvoHiMSNVfyW3QgfzDYvDfOqer5k25wSRic=";
   };
 }
