From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.lnkparse3: 1.5.1 -> 1.5.2
Date: Sat, 19 Apr 2025 10:39:18 +0000
Message-ID: <400034.patch.5b99a1782fad@nixpkgs.nixlore.dev>
In-Reply-To: <400034@nixpkgs.nixlore.dev>
References: <400034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400034/commits/5b99a1782fada32f5ebdc7b51aaa335723e9e035
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Matmaus/LnkParse3/compare/refs/tags/v1.5.1...refs/tags/v1.5.2

Changelog: https://github.com/Matmaus/LnkParse3/blob/1.5.2/CHANGELOG.md
---
 pkgs/development/python-modules/lnkparse3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lnkparse3/default.nix b/pkgs/development/python-modules/lnkparse3/default.nix
index 2f1c74cb7100..8323bf9e0056 100644
--- a/pkgs/development/python-modules/lnkparse3/default.nix
+++ b/pkgs/development/python-modules/lnkparse3/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "lnkparse3";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "Matmaus";
     repo = "LnkParse3";
     tag = "v${version}";
-    hash = "sha256-ebaKVl7GFoJiyQR7x4AN9Md8dtuYUchaN8ORbUrj5DY=";
+    hash = "sha256-z+qjPs7gHQMAUlnGLN06xZ0hyrAnBF8i0FbaiEpguNE=";
   };
 
   build-system = [ setuptools ];
