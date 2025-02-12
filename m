From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymunk: 6.11.0 -> 6.11.1
Date: Wed, 12 Feb 2025 17:21:58 +0000
Message-ID: <381507.patch.f6677aeede3c@nixpkgs.nixlore.dev>
In-Reply-To: <381507@nixpkgs.nixlore.dev>
References: <381507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381507/commits/f6677aeede3c8311360ea74b8fa9bed262ba6a0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymunk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymunk/default.nix b/pkgs/development/python-modules/pymunk/default.nix
index 36c0bccd31f6..ae16a5f5dd54 100644
--- a/pkgs/development/python-modules/pymunk/default.nix
+++ b/pkgs/development/python-modules/pymunk/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pymunk";
-  version = "6.11.0";
+  version = "6.11.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-OsbnC5goH/6AINeu+VBBjPOBG5BNOhHFRVz02G7M95Y=";
+    hash = "sha256-GReEn2Ph9pnfIdah9dHCUK3duuJenBJPC+12UVTJTvg=";
   };
 
   nativeBuildInputs = [ cffi ];
