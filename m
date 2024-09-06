From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.canary: 2024.2.1.4 -> 2024.2.1.5
Date: Fri, 06 Sep 2024 06:57:45 +0000
Message-ID: <340002.patch.63c1a4d62c30@nixpkgs.nixlore.dev>
In-Reply-To: <340002@nixpkgs.nixlore.dev>
References: <340002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340002/commits/63c1a4d62c3073a127f176d68508d3572527bb30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 68c5b6799f6d..a394baced75d 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -17,8 +17,8 @@ let
     sha256Hash = "sha256-Qn5NNW2Rt6f9QiEUamIumme45uUVeTiMJ/9niAC6ilM=";
   };
   latestVersion = {
-    version = "2024.2.1.4"; # "Android Studio Ladybug | 2024.2.1 Canary 8"
-    sha256Hash = "sha256-H2NN6/ywQCMunX1mk0gbgEoY75gHV+fpru+mZNe9fpk=";
+    version = "2024.2.1.5"; # "Android Studio Ladybug | 2024.2.1 Canary 9"
+    sha256Hash = "sha256-0F07jcsutarm464ahgo9hDh1jHo2aDEpIz5r9bxmNZw=";
   };
 in {
   # Attributes are named by their corresponding release channels
