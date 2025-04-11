From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.jsonrpclib-pelix: 0.4.3.3 -> 0.4.3.4
Date: Fri, 11 Apr 2025 13:34:15 +0000
Message-ID: <397941.patch.6db89ca2ecb9@nixpkgs.nixlore.dev>
In-Reply-To: <397941@nixpkgs.nixlore.dev>
References: <397941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397941/commits/6db89ca2ecb9f38de4a2fb7cb63898b853357e12
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 .../python-modules/jsonrpclib-pelix/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
index 314e3433dadf..622d76b9d95b 100644
--- a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
+++ b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
@@ -6,12 +6,13 @@
 
 buildPythonPackage rec {
   pname = "jsonrpclib-pelix";
-  version = "0.4.3.3";
+  version = "0.4.3.4";
   format = "setuptools";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-xJT+cQCxE5sTEUacKLwy0cuS5P8fRRH7cdaAcgXcN3M=";
+    pname = "jsonrpclib_pelix";
+    inherit version;
+    hash = "sha256-6C1vTakHp9ER75P9I2HIwgt50ki+T+mWeOCGJqqPy+8=";
   };
 
   doCheck = false; # test_suite="tests" in setup.py but no tests in pypi.
