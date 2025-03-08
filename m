From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyfronius: remove disabled
Date: Sat, 08 Mar 2025 00:40:47 +0000
Message-ID: <388095.patch.14b03f89c1fa@nixpkgs.nixlore.dev>
In-Reply-To: <388095@nixpkgs.nixlore.dev>
References: <388095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388095/commits/14b03f89c1faad141d1e86b40e2f2a68582a37ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfronius/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyfronius/default.nix b/pkgs/development/python-modules/pyfronius/default.nix
index 6787251c8b8e..ef05080a8b77 100644
--- a/pkgs/development/python-modules/pyfronius/default.nix
+++ b/pkgs/development/python-modules/pyfronius/default.nix
@@ -4,7 +4,6 @@
   aiounittest,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   pytestCheckHook,
   setuptools,
 }:
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.7.7";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "nielstron";
     repo = "pyfronius";
