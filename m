From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/66] python312Packages.habitipy: 0.3.1 -> 0.3.3
Date: Wed, 06 Nov 2024 22:19:21 +0000
Message-ID: <354094.patch.56aec06b4cc4@nixpkgs.nixlore.dev>
In-Reply-To: <354094@nixpkgs.nixlore.dev>
References: <354094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354094/commits/56aec06b4cc44125e5dcd804a5d5dd113e1676c9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ASMfreaK/habitipy/compare/faaca8840575fe8b807bf17acea6266d5ce92a99...v0.3.3
---
 pkgs/development/python-modules/habitipy/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/habitipy/default.nix b/pkgs/development/python-modules/habitipy/default.nix
index 980dc0726991..44548561b349 100644
--- a/pkgs/development/python-modules/habitipy/default.nix
+++ b/pkgs/development/python-modules/habitipy/default.nix
@@ -12,15 +12,14 @@
 
 buildPythonPackage rec {
   pname = "habitipy";
-  version = "0.3.1";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ASMfreaK";
     repo = "habitipy";
-    # TODO: https://github.com/ASMfreaK/habitipy/issues/27
-    rev = "faaca8840575fe8b807bf17acea6266d5ce92a99";
-    hash = "sha256-BGFUAntSNH0YYWn9nfKjIlpevF7MFs0csCPSp6IT6Ro=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-AEeTCrxLXkokRRnNUfW4y23Qdh8ek1F88GmCPLGb84A=";
   };
 
   build-system = [ setuptools ];
