From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] autoformatting
Date: Thu, 13 Mar 2025 18:17:40 +0000
Message-ID: <389581.patch.ebf212d8a018@nixpkgs.nixlore.dev>
In-Reply-To: <389581@nixpkgs.nixlore.dev>
References: <389581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389581/commits/ebf212d8a018bad2ed84a03ed289da949423f408
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mkdocs-simple-blog/default.nix         | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index bd8dcbb38872..a2ef5d83c6e6 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pythonOlder,
   mkdocs,
-  # Add any other dependencies listed in the project's requirements
+# Add any other dependencies listed in the project's requirements
 }:
 buildPythonPackage rec {
   pname = "mkdocs-simple-blog";
@@ -33,16 +33,14 @@ buildPythonPackage rec {
   # Disable tests if they're not included or need special setup
   doCheck = false;
 
-  pythonImportsCheck = ["mkdocs_simple_blog"];
+  pythonImportsCheck = [ "mkdocs_simple_blog" ];
 
   meta = with lib; {
     description = "A simple blog generator plugin for MkDocs";
     homepage = "https://github.com/FernandoCelmer/mkdocs-simple-blog";
     license = licenses.mit; # Verify the correct license from the project
     maintainers = with maintainers; [
-      /*
-      Add your name/identifier here
-      */
+      # Add your name/identifier here
     ];
   };
 }
