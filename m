From: "anna" <anna328p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inconsolata: install variable font
Date: Wed, 15 Jan 2025 22:58:34 +0000
Message-ID: <374163.patch.e96980a1ee8d@nixpkgs.nixlore.dev>
In-Reply-To: <374163@nixpkgs.nixlore.dev>
References: <374163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374163/commits/e96980a1ee8d8f276acfbd5b6b66d50557dc1991
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inconsolata/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/inconsolata/package.nix b/pkgs/by-name/in/inconsolata/package.nix
index a2493ed2d227..02968d0ce9b8 100644
--- a/pkgs/by-name/in/inconsolata/package.nix
+++ b/pkgs/by-name/in/inconsolata/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
   };
 
   installPhase = ''
-    install -m644 --target $out/share/fonts/truetype/inconsolata -D $src/ofl/inconsolata/static/*.ttf
+    install -m644 --target $out/share/fonts/truetype/inconsolata -D $src/ofl/inconsolata/static/*.ttf $src/ofl/inconsolata/*.ttf
   '';
 
   meta = with lib; {
