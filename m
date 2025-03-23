From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.atpublic: update disabled
Date: Sun, 23 Mar 2025 13:49:51 +0000
Message-ID: <392388.patch.8443dbf7fd47@nixpkgs.nixlore.dev>
In-Reply-To: <392388@nixpkgs.nixlore.dev>
References: <392388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392388/commits/8443dbf7fd47c40e9592a469976015fe36f742ec
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atpublic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/atpublic/default.nix b/pkgs/development/python-modules/atpublic/default.nix
index 9789b8c47122..c423caf3b7e9 100644
--- a/pkgs/development/python-modules/atpublic/default.nix
+++ b/pkgs/development/python-modules/atpublic/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   version = "5.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitLab {
     owner = "warsaw";
