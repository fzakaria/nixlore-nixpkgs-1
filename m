From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cashews: 7.2.0 -> 7.3.2
Date: Mon, 09 Sep 2024 03:14:13 +0000
Message-ID: <340667.patch.6e0e2aef13b3@nixpkgs.nixlore.dev>
In-Reply-To: <340667@nixpkgs.nixlore.dev>
References: <340667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340667/commits/6e0e2aef13b35562e578df10aad55ebfca8659c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cashews/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cashews/default.nix b/pkgs/development/python-modules/cashews/default.nix
index af6f0a3d0cef..2806aaba82ad 100644
--- a/pkgs/development/python-modules/cashews/default.nix
+++ b/pkgs/development/python-modules/cashews/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "cashews";
-  version = "7.2.0";
+  version = "7.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Krukov";
     repo = "cashews";
     rev = "refs/tags/${version}";
-    hash = "sha256-7T9M8ioeTjW7OmcHyxZ6awNfp9kVU8Hi+Lgy17jXxK4=";
+    hash = "sha256-mUF+y3rht4e+3qGwjRadjEU331hOkEZpknDjIlxDSzU=";
   };
 
   build-system = [ setuptools ];
