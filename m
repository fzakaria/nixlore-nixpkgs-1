From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.boto3-stubs: 1.36.11 -> 1.36.12
Date: Tue, 04 Feb 2025 10:11:25 +0000
Message-ID: <379308.patch.9f28f24bf880@nixpkgs.nixlore.dev>
In-Reply-To: <379308@nixpkgs.nixlore.dev>
References: <379308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379308/commits/9f28f24bf880e0d2987b7d697a62709a81a4fc1a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 6663feddc114..18268986a06f 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -359,7 +359,7 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.36.11";
+  version = "1.36.12";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -367,7 +367,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-tBzTzvXEQvL3fRCkYJ//qowiMjKzYRVK9nT1WWUfcIk=";
+    hash = "sha256-NjevOynbE+wjSe92X05/rn8Ju3CMO4vJPdmoET4+Tpw=";
   };
 
   build-system = [ setuptools ];
