From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiobafi6: 0.9.0 -> 0.10.0
Date: Fri, 04 Jul 2025 05:03:31 +0000
Message-ID: <422283.patch.a0a53485396f@nixpkgs.nixlore.dev>
In-Reply-To: <422283@nixpkgs.nixlore.dev>
References: <422283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422283/commits/a0a53485396f1dbf58dac165ae5f4e3d4d857b90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiobafi6/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiobafi6/default.nix b/pkgs/development/python-modules/aiobafi6/default.nix
index 17f5df7a0941..cf182ff1eb5b 100644
--- a/pkgs/development/python-modules/aiobafi6/default.nix
+++ b/pkgs/development/python-modules/aiobafi6/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "aiobafi6";
-  version = "0.9.0";
+  version = "0.10.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.10";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "jfroy";
     repo = "aiobafi6";
     tag = version;
-    hash = "sha256-QxjrspvNrcMcGChjj1B4QF/SnWCsGmPxnI2bWAL6BiI=";
+    hash = "sha256-7NIpIRVs6PFPByrGfVDA6P7JTvXGrzbH/lOPdPfZH04=";
   };
 
   nativeBuildInputs = [ poetry-core ];
