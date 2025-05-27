From: "Erwin Boskma" <erwin@datarift.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libgourou: Update homepage URL
Date: Tue, 27 May 2025 14:37:47 +0000
Message-ID: <411429.patch.7219c97de67d@nixpkgs.nixlore.dev>
In-Reply-To: <411429@nixpkgs.nixlore.dev>
References: <411429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411429/commits/7219c97de67d17de1c6755d27f5347cc36aa772c
X-GitHub-Login: eboskma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgourou/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libgourou/package.nix b/pkgs/by-name/li/libgourou/package.nix
index 59fc3f7ded25..b790d56deb29 100644
--- a/pkgs/by-name/li/libgourou/package.nix
+++ b/pkgs/by-name/li/libgourou/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Implementation of Adobe's ADEPT protocol for ePub/PDF DRM";
-    homepage = "https://indefero.soutade.fr/p/libgourou";
+    homepage = "https://forge.soutade.fr/soutade/libgourou";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ autumnal ];
     platforms = platforms.all;
