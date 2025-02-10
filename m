From: "Colin King" <colin@mercury.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shen-sbcl: add hakujin as maintainer
Date: Mon, 10 Feb 2025 03:42:21 +0000
Message-ID: <380807.patch.8eb346672070@nixpkgs.nixlore.dev>
In-Reply-To: <380807@nixpkgs.nixlore.dev>
References: <380807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380807/commits/8eb34667207004c8bd5d4a3a8b24ff8d23340fbe
X-GitHub-Login: hakujin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds hakujin (Colin King) as a maintainer for `shen-sbcl`.
---
 pkgs/by-name/sh/shen-sbcl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shen-sbcl/package.nix b/pkgs/by-name/sh/shen-sbcl/package.nix
index 71a975b1413c..281b43810ecb 100644
--- a/pkgs/by-name/sh/shen-sbcl/package.nix
+++ b/pkgs/by-name/sh/shen-sbcl/package.nix
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Port of Shen running on Steel Bank Common Lisp";
     changelog = "https://shenlanguage.org/download.html#kernel";
     platforms = sbcl.meta.platforms;
-    maintainers = with lib.maintainers; [ bsima ];
+    maintainers = with lib.maintainers; [ hakujin ];
     license = lib.licenses.bsd3;
     mainProgram = "shen-sbcl";
   };
