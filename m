From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/ms/mscompress/package.nix
Date: Thu, 21 Mar 2024 10:26:42 +0000
Message-ID: <297688.patch.c57a5dc50dc3@nixpkgs.nixlore.dev>
In-Reply-To: <297688@nixpkgs.nixlore.dev>
References: <297688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297688/commits/c57a5dc50dc32c393373664d9eed2d7524745c92
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/ms/mscompress/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ms/mscompress/package.nix b/pkgs/by-name/ms/mscompress/package.nix
index a668d2b6b9a2..e6bc49feb187 100644
--- a/pkgs/by-name/ms/mscompress/package.nix
+++ b/pkgs/by-name/ms/mscompress/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   postInstall = ''
-    install -Dm444 -t $out/share/doc/${finalAttrs.pname} ChangeLog README TODO
+    install -Dm444 -t $out/share/doc/mscompress ChangeLog README TODO
   '';
 
   meta = with lib; {
