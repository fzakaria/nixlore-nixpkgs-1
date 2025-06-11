From: "Pavel Kalugin" <kalugin.pe@phystech.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Support darwin in antlr 3.5
Date: Wed, 11 Jun 2025 20:06:39 +0000
Message-ID: <415942.patch.ca41e89139cd@nixpkgs.nixlore.dev>
In-Reply-To: <415942@nixpkgs.nixlore.dev>
References: <415942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415942/commits/ca41e89139cdb7c4acbebe72228a3389de549620
X-GitHub-Login: p4vook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/antlr/3.5.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/antlr/3.5.nix b/pkgs/development/tools/parsing/antlr/3.5.nix
index 86141bec484a..f0804a2e6868 100644
--- a/pkgs/development/tools/parsing/antlr/3.5.nix
+++ b/pkgs/development/tools/parsing/antlr/3.5.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.antlr.org/";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ lib.maintainers.workflow ];
   };
 }
