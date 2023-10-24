From: "Ilya V. Schurov" <ilya@schurov.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixing EditorConfig error
Date: Tue, 24 Oct 2023 13:28:26 +0000
Message-ID: <263140.patch.fb1ed1bcb3bc@nixpkgs.nixlore.dev>
In-Reply-To: <263140@nixpkgs.nixlore.dev>
References: <263140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263140/commits/fb1ed1bcb3bce4266322a891d4cae7b132bc5597
X-GitHub-Login: ischurov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/combinadics/default.nix    | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/combinadics/default.nix b/pkgs/development/python-modules/combinadics/default.nix
index 3603f932bd4d..d43ba1f5f962 100644
--- a/pkgs/development/python-modules/combinadics/default.nix
+++ b/pkgs/development/python-modules/combinadics/default.nix
@@ -1,20 +1,20 @@
 {lib
-, buildPythonPackage
-, fetchPypi
+  , buildPythonPackage
+  , fetchPypi
 }:
 
 buildPythonPackage rec {
-	pname = "combinadics";
-	version = "0.0.3";
-	src = fetchPypi {
-		inherit pname version;
-		sha256 = "sha256-CFbtDgcbrFKEYknegVRSUZbc+jS0OCGN53ZYBAUAFD4=";
-	};
-	doCheck = false;
-	meta = with lib; {
-	    homepage = "https://github.com/neoglez/combinadics";
-	    description = "Combinatorial system of degree k ranking and unranking";
-	    license = licenses.mit;
-	    maintainers = with maintainers; [ ];
-	};
+  pname = "combinadics";
+  version = "0.0.3";
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-CFbtDgcbrFKEYknegVRSUZbc+jS0OCGN53ZYBAUAFD4=";
+  };
+  doCheck = false;
+  meta = with lib; {
+    homepage = "https://github.com/neoglez/combinadics";
+    description = "Combinatorial system of degree k ranking and unranking";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
 }
