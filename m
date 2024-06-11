From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.babel: adopt
Date: Tue, 11 Jun 2024 23:52:07 +0000
Message-ID: <319168.patch.b43a0a0b55ae@nixpkgs.nixlore.dev>
In-Reply-To: <319168@nixpkgs.nixlore.dev>
References: <319168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319168/commits/b43a0a0b55aefad319cf24d90a45b65bf2571c74
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/babel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
index 3bd0b83f2db0..41d97bb1565c 100644
--- a/pkgs/development/python-modules/babel/default.nix
+++ b/pkgs/development/python-modules/babel/default.nix
@@ -55,6 +55,6 @@ buildPythonPackage rec {
     description = "Collection of internationalizing tools";
     mainProgram = "pybabel";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ getchoo ];
   };
 }
