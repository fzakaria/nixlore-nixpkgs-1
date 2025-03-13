From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fixing stuff
Date: Thu, 13 Mar 2025 18:17:41 +0000
Message-ID: <389581.patch.bb726569b6a8@nixpkgs.nixlore.dev>
In-Reply-To: <389581@nixpkgs.nixlore.dev>
References: <389581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389581/commits/bb726569b6a8fb18fa90822fd24200fe6eb32104
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mkdocs-simple-blog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index a2ef5d83c6e6..27e37cfbb448 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -10,7 +10,7 @@ buildPythonPackage rec {
   pname = "mkdocs-simple-blog";
   version = "0.1.0"; # Update this with the correct version from the project
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "FernandoCelmer";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   ];
 
   # Disable tests if they're not included or need special setup
-  doCheck = false;
+  doCheck = true;
 
   pythonImportsCheck = [ "mkdocs_simple_blog" ];
 
