From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmlsec: add myself as maintainer
Date: Sun, 23 Feb 2025 15:12:44 +0000
Message-ID: <384534.patch.ffbe04dd2ddd@nixpkgs.nixlore.dev>
In-Reply-To: <384534@nixpkgs.nixlore.dev>
References: <384534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384534/commits/ffbe04dd2ddd20d3fd2882d619be12ed954be6fe
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlsec/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmlsec/package.nix b/pkgs/by-name/xm/xmlsec/package.nix
index fe30ad6150b8..97c86ebb1f21 100644
--- a/pkgs/by-name/xm/xmlsec/package.nix
+++ b/pkgs/by-name/xm/xmlsec/package.nix
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://www.aleksey.com/xmlsec/download.html";
     license = licenses.mit;
     mainProgram = "xmlsec1";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.b4dm4n ];
     platforms = with platforms; linux ++ darwin;
   };
 })
