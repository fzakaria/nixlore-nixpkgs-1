From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2024.2.1.1 -> 2024.2.1.3
Date: Sun, 18 Aug 2024 03:40:10 +0000
Message-ID: <335503.patch.b74e7a74498f@nixpkgs.nixlore.dev>
In-Reply-To: <335503@nixpkgs.nixlore.dev>
References: <335503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335503/commits/b74e7a74498f63ffac3153df86d8be73d8936f0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 5f1b2822f5c7..8e06f7a07d1b 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -17,8 +17,8 @@ let
     sha256Hash = "sha256-Qn5NNW2Rt6f9QiEUamIumme45uUVeTiMJ/9niAC6ilM=";
   };
   latestVersion = {
-    version = "2024.2.1.1"; # "Android Studio Ladybug | 2024.2.1 Canary 5"
-    sha256Hash = "sha256-yfb23cYwRghUA04Ckf4I2yfqmdED9sf//0FSeWL+ze4=";
+    version = "2024.2.1.3"; # "Android Studio Ladybug | 2024.2.1 Canary 7"
+    sha256Hash = "sha256-HECowgJ7b6PjYHb+lRuFLzl9wWwWfFWNI0cSijwG7LA=";
   };
 in {
   # Attributes are named by their corresponding release channels
