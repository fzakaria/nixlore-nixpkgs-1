From: "Justin Bassett" <Bassett.JustinT@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: 2024.2.2.13 -> 2024.2.2.14
Date: Sun, 16 Feb 2025 13:47:17 +0000
Message-ID: <382566.patch.f18b8a23a2ad@nixpkgs.nixlore.dev>
In-Reply-To: <382566@nixpkgs.nixlore.dev>
References: <382566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382566/commits/f18b8a23a2ad5d77c0a457d34d28abe9edf4a8e4
X-GitHub-Login: JBassett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

androidStudioPackages.beta: 2024.3.1.10 -> 2024.3.1.11
androidStudioPackages.canary: 2024.3.2.2 -> 2024.3.2.5
---
 pkgs/applications/editors/android-studio/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 98eaa59575bb..b7ebb7289a9d 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -9,16 +9,16 @@ let
     inherit tiling_wm;
   };
   stableVersion = {
-    version = "2024.2.2.13"; # "Android Studio Ladybug Feature Drop | 2024.2.2"
-    sha256Hash = "sha256-t/4e1KeVm9rKeo/VdGHbv5ogXrI8whjtgo7YjouZjLU=";
+    version = "2024.2.2.14"; # "Android Studio Ladybug Feature Drop | 2024.2.2 Patch 1"
+    sha256Hash = "sha256-c9t8GQw2azYIf4vyiKSolnbGTUeq25rYxSgBDei7I0Q=";
   };
   betaVersion = {
-    version = "2024.3.1.10"; # "Android Studio Meerkat | 2024.3.1 Beta 1"
-    sha256Hash = "sha256-UxxofUCJGhQTLMwHGaSdNDqWnjkpRVwm2oqLLp3jR8E=";
+    version = "2024.3.1.11"; # "Android Studio Meerkat | 2024.3.1 RC 1"
+    sha256Hash = "sha256-6nViPI61A9XJbKxsrbLrn2tiPKaqi6Mw9RIi49Sl+7M=";
   };
   latestVersion = {
-    version = "2024.3.2.2"; # "Android Studio Meerkat Feature Drop | 2024.3.2 Canary 2"
-    sha256Hash = "sha256-P0yBlqcuTSmJ4gmSvSCW31ARqDBC3NC8PozQHIXPS8Y=";
+    version = "2024.3.2.5"; # "Android Studio Meerkat Feature Drop | 2024.3.2 Canary 5"
+    sha256Hash = "sha256-5HHUDZHIJkzx7iu89Ds/pjnsB2CBqz7VSUgb9VuqtKo=";
   };
 in {
   # Attributes are named by their corresponding release channels
