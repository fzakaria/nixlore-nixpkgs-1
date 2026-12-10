From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gradle_9: 9.9.3 -> 9.9.4
Date: Thu, 10 Dec 2026 15:29:44 +0000
Message-ID: <600377.patch.a31b413e5fcb@nixpkgs.nixlore.dev>
In-Reply-To: <600377@nixpkgs.nixlore.dev>
References: <600377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600377/commits/a31b413e5fcb537e4da587995de33b00173f560a
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210152944.baKTr_k6L1-JYzpL6D2unGalQCIMrDhgvLbwhFlh6KM@z>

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
