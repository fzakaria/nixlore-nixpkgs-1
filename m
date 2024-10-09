From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] ftjam: use mirror url
Date: Wed, 09 Oct 2024 10:08:33 +0000
Message-ID: <347454.patch.f85b83444376@nixpkgs.nixlore.dev>
In-Reply-To: <347454@nixpkgs.nixlore.dev>
References: <347454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347454/commits/f85b834443768314a093c1c12c6d86a8b503ea46
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ftjam/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ft/ftjam/package.nix b/pkgs/by-name/ft/ftjam/package.nix
index 7bfdc5f804a4..b78215472a7c 100644
--- a/pkgs/by-name/ft/ftjam/package.nix
+++ b/pkgs/by-name/ft/ftjam/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "2.5.2";
 
   src = fetchurl {
-    url = "https://downloads.sourceforge.net/project/freetype/ftjam/${finalAttrs.version}/ftjam-${finalAttrs.version}.tar.bz2";
+    url = "mirror://sourceforge/project/freetype/ftjam/${finalAttrs.version}/ftjam-${finalAttrs.version}.tar.bz2";
     hash = "sha256-6JdzUAqSkS3pGOn+v/q+S2vOedaa8ZRDX04DK4ptZqM=";
   };
 
