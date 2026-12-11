From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gradle_9: 9.9.3 -> 9.9.4
Date: Fri, 11 Dec 2026 17:31:48 +0000
Message-ID: <600923.patch.7096f4135d70@nixpkgs.nixlore.dev>
In-Reply-To: <600923@nixpkgs.nixlore.dev>
References: <600923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600923/commits/7096f4135d7039a0dbe108ab6d75324d9c608999
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a31b413e5fcb537e4da587995de33b00173f560a)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index c113855a2da3..3b55930e2d34 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -420,8 +420,8 @@ rec {
   # https://docs.gradle.org/current/userguide/compatibility.html
 
   gradle_9 = mkGradle {
-    version = "9.9.3";
-    hash = "sha256-TyE1t0HycqzIjBaKUiAqCmP87uDNYe51PaeWlM0rHks=";
+    version = "9.9.4";
+    hash = "sha256-sulIhJiiSV0S9JnVXJoW/Eixlh7wUdOE4TJ24zPen5s=";
     defaultJava = jdk25;
     updateScriptMajorVersion = "9";
     extraNativePlatformJars =
