From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.fabric: add getchoo as maintainer
Date: Sun, 20 Oct 2024 17:07:24 +0000
Message-ID: <350059.patch.172f2c1245e5@nixpkgs.nixlore.dev>
In-Reply-To: <350059@nixpkgs.nixlore.dev>
References: <350059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350059/commits/172f2c1245e593140d1dd9ecc44923478cefdced
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fabric/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fabric/default.nix b/pkgs/development/python-modules/fabric/default.nix
index e066b28f9652..c3638c2d3b37 100644
--- a/pkgs/development/python-modules/fabric/default.nix
+++ b/pkgs/development/python-modules/fabric/default.nix
@@ -57,7 +57,7 @@ buildPythonPackage rec {
     homepage = "http://fabfile.org/";
     changelog = "https://www.fabfile.org/changelog.html";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "fab";
   };
 }
