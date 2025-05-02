From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencolorio_1: use gitMinimal
Date: Fri, 02 May 2025 02:22:14 +0000
Message-ID: <403515.patch.f92c8fa9dcba@nixpkgs.nixlore.dev>
In-Reply-To: <403515@nixpkgs.nixlore.dev>
References: <403515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403515/commits/f92c8fa9dcbac039cb3ba2e39401de82b5bf900e
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencolorio/1.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
index e910b77decae..c91fee14ed23 100644
--- a/pkgs/development/libraries/opencolorio/1.x.nix
+++ b/pkgs/development/libraries/opencolorio/1.x.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   cmake,
-  git,
+  gitMinimal,
   pkg-config,
   lcms2,
   tinyxml,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAtts: {
   # TODO: Investigate whether git can be dropped: It's only used to apply patches
   nativeBuildInputs = [
     cmake
-    git
+    gitMinimal
     pkg-config
   ];
 
