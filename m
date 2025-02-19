From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kikit: 1.6.0 -> 1.7.0
Date: Wed, 19 Feb 2025 21:20:00 +0000
Message-ID: <383480.patch.636a1207c461@nixpkgs.nixlore.dev>
In-Reply-To: <383480@nixpkgs.nixlore.dev>
References: <383480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383480/commits/636a1207c461961db3d8c008d2183e64cb0bc973
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kikit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index 69e7c4eef099..d299f8614123 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -25,7 +25,7 @@ let
 in
 buildPythonApplication rec {
   pname = "kikit";
-  version = "1.6.0";
+  version = "1.7.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -34,7 +34,7 @@ buildPythonApplication rec {
     owner = "yaqwsx";
     repo = "KiKit";
     tag = "v${version}";
-    hash = "sha256-r8LQcy3I6hmcrU/6HfPAYJd+cEZdhad6DUldC9HvXZU=";
+    hash = "sha256-b4I+RvxjCAcHam/uhvUQZrnET9QWeBlhobLeXkMcdRA=";
   };
 
   propagatedBuildInputs = [
@@ -82,7 +82,7 @@ buildPythonApplication rec {
   meta = with lib; {
     description = "Automation for KiCAD boards";
     homepage = "https://github.com/yaqwsx/KiKit/";
-    changelog = "https://github.com/yaqwsx/KiKit/releases/tag/v${version}";
+    changelog = "https://github.com/yaqwsx/KiKit/releases/tag/${src.tag}";
     maintainers = with maintainers; [
       jfly
       matusf
