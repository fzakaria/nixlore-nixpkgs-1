From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python313Packages.shapely: 2.0.7 -> 2.1.0
Date: Sat, 17 May 2025 22:57:08 +0000
Message-ID: <408185.patch.c4ba9d6c8479@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/c4ba9d6c8479837845a7062a9043639e0fffcf9a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shapely/shapely/blob/2.1.0/CHANGES.txt
---
 pkgs/development/python-modules/shapely/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
index 91add277496e..3e204277afbe 100644
--- a/pkgs/development/python-modules/shapely/default.nix
+++ b/pkgs/development/python-modules/shapely/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "shapely";
-  version = "2.0.7";
+  version = "2.1.0";
   pyproject = true;
   disabled = pythonOlder "3.7";
 
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "shapely";
     repo = "shapely";
     tag = version;
-    hash = "sha256-oq08nDeCdS6ARISai/hKM74v+ezSxO2PpSzas/ZFVaw=";
+    hash = "sha256-Co3acjWsGWjwzMoklRx2CqBDOlEpaj3wWenLWxopvKY=";
   };
 
   nativeBuildInputs = [
