From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallery-dl: 1.28.1 -> 1.28.2
Date: Fri, 20 Dec 2024 19:58:51 +0000
Message-ID: <366920.patch.2f47186286c4@nixpkgs.nixlore.dev>
In-Reply-To: <366920@nixpkgs.nixlore.dev>
References: <366920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366920/commits/2f47186286c425415759f973f2ae0f5166f2047f
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mikf/gallery-dl/releases/tag/v1.28.2
Diff: https://github.com/mikf/gallery-dl/compare/v1.28.1...v1.28.2
---
 pkgs/applications/misc/gallery-dl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/gallery-dl/default.nix b/pkgs/applications/misc/gallery-dl/default.nix
index 18891bb8b339..ee8f01cca99f 100644
--- a/pkgs/applications/misc/gallery-dl/default.nix
+++ b/pkgs/applications/misc/gallery-dl/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonApplication rec {
   pname = "gallery-dl";
-  version = "1.28.1";
+  version = "1.28.2";
   format = "setuptools";
 
   src = fetchPypi {
     inherit version;
     pname = "gallery_dl";
-    hash = "sha256-1UxLZZoDJsaiPqb+zaiWb9TyQIknKlrz6RN21B0sNe4=";
+    hash = "sha256-8ebzm0SvbD0TH/YaM2ne2z6ud78MfhrJeK+zRcPtkEg=";
   };
 
   propagatedBuildInputs = [
