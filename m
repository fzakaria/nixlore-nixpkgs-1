From: "Jan Christoph Ebersbach" <jceb@e-jc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/xa/xautocfg/package.nix
Date: Mon, 19 Aug 2024 05:27:58 +0000
Message-ID: <335733.patch.e11d1707907c@nixpkgs.nixlore.dev>
In-Reply-To: <335733@nixpkgs.nixlore.dev>
References: <335733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335733/commits/e11d1707907c94cbeb6e4bbf91ce294671e1d4f9
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/xa/xautocfg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
index d2f67dd7202f..aa1d460ab939 100644
--- a/pkgs/by-name/xa/xautocfg/package.nix
+++ b/pkgs/by-name/xa/xautocfg/package.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   makeFlags = [
-    "PREFIX=$(out)"
-    "MANPREFIX=$(out)"
+    "PREFIX=${placeholder "out"}"
+    "MANPREFIX=${placeholder "out"}"
   ];
 
   meta = {
