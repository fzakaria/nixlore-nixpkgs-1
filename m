From: "Julius Babies" <julius@familie-babies.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update default.nix
Date: Wed, 20 Nov 2024 09:57:33 +0000
Message-ID: <357521.patch.43b5e043f9ba@nixpkgs.nixlore.dev>
In-Reply-To: <357521@nixpkgs.nixlore.dev>
References: <357521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357521/commits/43b5e043f9bac67d03f0193b09a3d534aa3238a9
X-GitHub-Login: Julius-Babies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index fef5ecbc3730..a294fe935cb7 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -9,12 +9,12 @@ let
     inherit tiling_wm;
   };
   stableVersion = {
-    version = "2024.2.1.9"; # "Android Studio Ladybug | 2024.2.1"
-    sha256Hash = "sha256-18ppVeAvxx6kNBOjSKcZjbEMNt8khKmohMq3JErX7pY=";
+    version = "2024.2.1.11"; # "Android Studio Ladybug | 2024.2.1 Patch 2"
+    sha256Hash = "sha256-gfL6XacqtvavrMpKUyfeUZHhM60CcG4+5EDchli4zcM=";
   };
   betaVersion = {
-    version = "2024.2.1.8"; # "Android Studio Ladybug | 2024.2.1 RC 1"
-    sha256Hash = "sha256-Kb/1+g9rIuU/pAO1ue5h0+BU7OCE09QqV9XFoiJxBL4=";
+    version = "2024.2.2.10"; # "Android Studio Ladybug Feature Drop | 2024.2.2 Beta 1"
+    sha256Hash = "sha256-cDNM+23RmU5f7egCy78WtQ0xVi9Wz/s2mMi+/s7YIWM=";
   };
   latestVersion = {
     version = "2024.3.1.2"; # "Android Studio Meerkat | 2024.3.1 Canary 2"
