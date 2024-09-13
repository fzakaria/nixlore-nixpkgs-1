From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.ipycanvas: 0.13.2 -> 0.13.3
Date: Fri, 13 Sep 2024 14:01:33 +0000
Message-ID: <341588.patch.b7e75d170edb@nixpkgs.nixlore.dev>
In-Reply-To: <341588@nixpkgs.nixlore.dev>
References: <341588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341588/commits/b7e75d170edb23d0074fbb0eab1c3ebb4f602845
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jupyter-widgets-contrib/ipycanvas/releases/tag/0.13.3
---
 pkgs/development/python-modules/ipycanvas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ipycanvas/default.nix b/pkgs/development/python-modules/ipycanvas/default.nix
index 34bb4c7916ab..2a0e06c9ec02 100644
--- a/pkgs/development/python-modules/ipycanvas/default.nix
+++ b/pkgs/development/python-modules/ipycanvas/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "ipycanvas";
-  version = "0.13.2";
+  version = "0.13.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Ujh9nYf2WVXzlVL7eSfEReXl5JN9hTgU2RDL6O+g+3k=";
+    hash = "sha256-ToZ8UJsB9cTPwAn32SHjLloSoCmshW54wE/xW2VpLEo=";
   };
 
   # We relax dependencies here instead of pulling in a patch because upstream
