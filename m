From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python313Packages.python-google-drive-api: 0.0.2 -> 0.1.0
Date: Mon, 10 Feb 2025 22:13:15 +0000
Message-ID: <381007.patch.9f6a82d4e544@nixpkgs.nixlore.dev>
In-Reply-To: <381007@nixpkgs.nixlore.dev>
References: <381007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381007/commits/9f6a82d4e5440e3327a6bc42365aa6fbc4580832
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tronikos/python-google-drive-api/compare/refs/tags/v0.0.2...v0.1.0
---
 .../python-modules/python-google-drive-api/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-google-drive-api/default.nix b/pkgs/development/python-modules/python-google-drive-api/default.nix
index 1cb239fb79ba..2bc002671006 100644
--- a/pkgs/development/python-modules/python-google-drive-api/default.nix
+++ b/pkgs/development/python-modules/python-google-drive-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "python-google-drive-api";
-  version = "0.0.2";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "python-google-drive-api";
     tag = "v${version}";
-    hash = "sha256-JvPaMD7UHDqCQCoh1Q8jNFw4R7Jbp2YQDBI3xVp1L1g=";
+    hash = "sha256-3es2rmndahH+DMEEwjBxyZKd27qDZIocPbzScF7B5fA=";
   };
 
   build-system = [ setuptools ];
