From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mistletoe: 1.3.0 -> 1.4.0
Date: Sun, 14 Jul 2024 12:34:08 +0000
Message-ID: <327096.patch.4db17619ee8d@nixpkgs.nixlore.dev>
In-Reply-To: <327096@nixpkgs.nixlore.dev>
References: <327096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327096/commits/4db17619ee8d7f51e409672f688419d063d96e69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistletoe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistletoe/default.nix b/pkgs/development/python-modules/mistletoe/default.nix
index 6a32ea2e058d..ec33d7bec839 100644
--- a/pkgs/development/python-modules/mistletoe/default.nix
+++ b/pkgs/development/python-modules/mistletoe/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "mistletoe";
-  version = "1.3.0";
+  version = "1.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "miyuchina";
     repo = "mistletoe";
     rev = "refs/tags/v${version}";
-    hash = "sha256-MMBfH4q5AtC/azQUj1a1tMz1MdUf4ad5/tl7lcQCTOw=";
+    hash = "sha256-jFU16vdASGVSPq+TJ/6cN7IGkE/61SL9BWCOPsVqNaU=";
   };
 
   pythonImportsCheck = [ "mistletoe" ];
