From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains: wip: update idea-community & pycharm
Date: Thu, 14 Dec 2023 07:08:47 +0000
Message-ID: <274163.patch.dfbf36fa3f21@nixpkgs.nixlore.dev>
In-Reply-To: <274163@nixpkgs.nixlore.dev>
References: <274163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274163/commits/dfbf36fa3f2166bbe22aafa247f3c52cdc4b05f8
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous update PRs did not actually update the source builds.

This commit is broken & WIP.
---
 .../editors/jetbrains/source/default.nix         | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/source/default.nix b/pkgs/applications/editors/jetbrains/source/default.nix
index d801af47578e..716e892c15a2 100644
--- a/pkgs/applications/editors/jetbrains/source/default.nix
+++ b/pkgs/applications/editors/jetbrains/source/default.nix
@@ -3,19 +3,19 @@
 
 {
   idea-community = callPackage ./build.nix {
-    buildVer = "232.9921.47";
+    buildVer = "233.11799.300";
     buildType = "idea";
-    ideaHash = "sha256-sibp2Pa+NNHEeHMDRol45XOK0JzEhIZeI7TY04SkIx4=";
-    androidHash = "sha256-bc/UlR0DJQiQ3mdscucHkvzkSQxD0KnDFIM9UIb7Inw=";
-    jpsHash = "sha256-dBz64oATg45BMwd6etncQm84eHQSfSE9kDbuU9IVpmo=";
+    ideaHash = "sha256-Z0vNJC9KbnLPpvvQ1kLaUG3GhX16wRIuFOSvDugBDDY=";
+    androidHash = "sha256-Z0vNJC9KbnLPpvvQ1kLaUG3GhX16wRIuFOSvDugBDDY=";
+    jpsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAJPS=";
     mvnDeps = ./idea_maven_artefacts.json;
   };
   pycharm-community = callPackage ./build.nix {
-    buildVer = "232.10072.31";
+    buildVer = "233.11799.298";
     buildType = "pycharm";
-    ideaHash = "sha256-NTQGz5HViQlJQaxcAnsliZS4NCKScVqx25FMILkBjpk=";
-    androidHash = "sha256-bc/UlR0DJQiQ3mdscucHkvzkSQxD0KnDFIM9UIb7Inw=";
-    jpsHash = "sha256-dBz64oATg45BMwd6etncQm84eHQSfSE9kDbuU9IVpmo=";
+    ideaHash = "sha256-Z0vNJC9KbnLPpvvQ1kLaUG3GhX16wRIuFOSvDugBDDY=";
+    androidHash = "sha256-Z0vNJC9KbnLPpvvQ1kLaUG3GhX16wRIuFOSvDugBDDY=";
+    jpsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAJPS=";
     mvnDeps = ./idea_maven_artefacts.json;
   };
 }
