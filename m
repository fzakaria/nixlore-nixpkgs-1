From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2024.1.3.3 -> 2024.2.1.1
Date: Sat, 10 Aug 2024 22:44:28 +0000
Message-ID: <333789.patch.f7a629d93433@nixpkgs.nixlore.dev>
In-Reply-To: <333789@nixpkgs.nixlore.dev>
References: <333789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333789/commits/f7a629d9343358306324e9449d141d87a51dc046
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index a90d0c170625..20b169554908 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -17,8 +17,8 @@ let
     sha256Hash = "sha256-/LrHYyrOPfnSliM5XUOzENjJ+G+M1Ajw31tFAOsbfnQ=";
   };
   latestVersion = {
-    version = "2024.1.3.3"; # "Android Studio Ladybug | 2024.1.3 Canary 3"
-    sha256Hash = "sha256-Ps3jMtNAdfPitFeXIFKpjSyM4si4tp4MrS3r5VURFh4=";
+    version = "2024.2.1.1"; # "Android Studio Ladybug | 2024.2.1 Canary 5"
+    sha256Hash = "sha256-yfb23cYwRghUA04Ckf4I2yfqmdED9sf//0FSeWL+ze4=";
   };
 in {
   # Attributes are named by their corresponding release channels
