From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyflic: 2.0.3 -> 2.0.4
Date: Fri, 16 Aug 2024 20:39:29 +0000
Message-ID: <335210.patch.f9119f8838fd@nixpkgs.nixlore.dev>
In-Reply-To: <335210@nixpkgs.nixlore.dev>
References: <335210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335210/commits/f9119f8838fde7df90f3fd21bce4acb7586587ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/soldag/pyflic/compare/2.0.3...2.0.4
---
 pkgs/development/python-modules/pyflic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyflic/default.nix b/pkgs/development/python-modules/pyflic/default.nix
index 7e636607b0ed..09b80a3aaf14 100644
--- a/pkgs/development/python-modules/pyflic/default.nix
+++ b/pkgs/development/python-modules/pyflic/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "pyflic";
-  version = "2.0.3";
+  version = "2.0.4";
   format = "setuptools";
   disabled = pythonOlder "3.7";
 
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "soldag";
     repo = pname;
     rev = version;
-    sha256 = "0adf4k191138jmbsfhkhhbgaxcq97d1hr5w48ryxr1fig64sjqy2";
+    sha256 = "sha256-K1trMBZfc1aHSNSddq0v//Gv8ySgT/ONQYgrKWzw2qs=";
   };
 
   # Projec thas no tests
