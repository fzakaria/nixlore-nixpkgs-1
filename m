From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.bbox: remove with lib
Date: Tue, 15 Apr 2025 12:00:29 +0000
Message-ID: <398845.patch.0ee5b5a7b22d@nixpkgs.nixlore.dev>
In-Reply-To: <398845@nixpkgs.nixlore.dev>
References: <398845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398845/commits/0ee5b5a7b22d7e3bc91083485ed0262fe2cedaf9
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/development/python-modules/bbox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
index 7c7dd2527375..e46d0caf0738 100644
--- a/pkgs/development/python-modules/bbox/default.nix
+++ b/pkgs/development/python-modules/bbox/default.nix
@@ -55,10 +55,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bbox" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python library for 2D/3D bounding boxes";
     homepage = "https://github.com/varunagrawal/bbox";
-    license = licenses.mit;
-    maintainers = with maintainers; [ lucasew ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lucasew ];
   };
 }
