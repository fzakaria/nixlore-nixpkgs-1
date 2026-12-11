From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gradle_8: 8.14.8 -> 8.14.9
Date: Fri, 11 Dec 2026 17:31:49 +0000
Message-ID: <600923.patch.5804608d3b81@nixpkgs.nixlore.dev>
In-Reply-To: <600923@nixpkgs.nixlore.dev>
References: <600923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600923/commits/5804608d3b81855f33f9d27955ce604b5de64dc4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 794860a66223ef1c118aa6051bf4e7206b4010f8)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 3b55930e2d34..ff8b19f70684 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -428,8 +428,8 @@ rec {
       if stdenv.hostPlatform.isRiscV64 then gradle-native-platform-m29 else null;
   };
   gradle_8 = mkGradle {
-    version = "8.14.8";
-    hash = "sha256-lNqJaS/Dym0tDOa7SFSHYuoPGJe6REKG9cfzdZx69lE=";
+    version = "8.14.9";
+    hash = "sha256-p0sNYZ7l4A9mBSggnADWU7F2/yvdmPRJVzxYF8dMuP8=";
     defaultJava = jdk21;
     updateScriptMajorVersion = "8";
     extraNativePlatformJars = if stdenv.hostPlatform.isRiscV64 then gradle-native-platform else null;
