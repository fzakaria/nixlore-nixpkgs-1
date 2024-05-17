From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.pycognito: 2024.2.0 -> 2024.5.1
Date: Fri, 17 May 2024 10:55:57 +0000
Message-ID: <312418.patch.aab749341c7a@nixpkgs.nixlore.dev>
In-Reply-To: <312418@nixpkgs.nixlore.dev>
References: <312418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312418/commits/aab749341c7a6a498760f0de5e12a592ebe3b8f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pvizeli/pycognito/compare/refs/tags/2024.2.0...2024.5.1
---
 pkgs/development/python-modules/pycognito/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycognito/default.nix b/pkgs/development/python-modules/pycognito/default.nix
index e0f4e1d190a7..64dee507fd86 100644
--- a/pkgs/development/python-modules/pycognito/default.nix
+++ b/pkgs/development/python-modules/pycognito/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pycognito";
-  version = "2024.2.0";
+  version = "2024.5.1";
   format = "setuptools";
   disabled = isPy27;
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "pvizeli";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-VYko5KcJvnhPUceTll2BBJWb88SYnSL7S3mZ7XSLPSQ=";
+    hash = "sha256-U23fFLru4j6GnWMcYtsCW9BVJkVcCoefPH6oMijYGew=";
   };
 
   propagatedBuildInputs = [
