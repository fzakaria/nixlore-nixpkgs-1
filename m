From: "Kat Inskip" <kat@inskip.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] python3Packages.cppyy-cling: Suggested changes
Date: Tue, 28 Jan 2025 10:32:42 +0000
Message-ID: <377524.patch.41e6c4ae7422@nixpkgs.nixlore.dev>
In-Reply-To: <377524@nixpkgs.nixlore.dev>
References: <377524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377524/commits/41e6c4ae74226ce5d65d916bee87ef0b35cb4c46
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cppyy-cling/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cppyy-cling/default.nix b/pkgs/development/python-modules/cppyy-cling/default.nix
index 644f9ce8b390..f5de1a69d034 100644
--- a/pkgs/development/python-modules/cppyy-cling/default.nix
+++ b/pkgs/development/python-modules/cppyy-cling/default.nix
@@ -71,10 +71,10 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/wlav/cppyy-backend/blob/master/cling/";
     description = "Re-packaged Cling, as backend for cppyy";
-    license = licenses.bsd3Lbnl;
-    maintainers = with maintainers; [ kittywitch ];
+    license = lib.licenses.bsd3Lbnl;
+    maintainers = with lib.maintainers; [ kittywitch ];
   };
 }
