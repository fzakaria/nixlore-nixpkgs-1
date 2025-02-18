From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mmh3: 5.0.1 -> 5.1.0
Date: Tue, 18 Feb 2025 05:03:53 +0000
Message-ID: <383014.patch.6e22e60ea245@nixpkgs.nixlore.dev>
In-Reply-To: <383014@nixpkgs.nixlore.dev>
References: <383014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383014/commits/6e22e60ea245d16a0dd161b69b65f9785bd15d62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmh3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mmh3/default.nix b/pkgs/development/python-modules/mmh3/default.nix
index 01f34d240df6..746bb63b40c2 100644
--- a/pkgs/development/python-modules/mmh3/default.nix
+++ b/pkgs/development/python-modules/mmh3/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "mmh3";
-  version = "5.0.1";
+  version = "5.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "hajimes";
     repo = "mmh3";
     tag = "v${version}";
-    hash = "sha256-no3wbBxEz1UPiN25HvZGAUV1QxZydJB0Hb2Ib9ZrAUY=";
+    hash = "sha256-56LrJuoBvhGgw+w4GIQ0XEQtf5oR87el+gZxgBYkyx0=";
   };
 
   build-system = [ setuptools ];
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python wrapper for MurmurHash3, a set of fast and robust hash functions";
     homepage = "https://github.com/hajimes/mmh3";
-    changelog = "https://github.com/hajimes/mmh3/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/hajimes/mmh3/blob/${src.tag}/CHANGELOG.md";
     license = licenses.cc0;
     maintainers = [ ];
   };
