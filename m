From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clipper2: use lib.platforms.all
Date: Sat, 13 Jul 2024 15:00:10 +0000
Message-ID: <326844.patch.d09ac17c838d@nixpkgs.nixlore.dev>
In-Reply-To: <326844@nixpkgs.nixlore.dev>
References: <326844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326844/commits/d09ac17c838dc066ac6f5dd4ed4667245eac903b
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While there might actually be broken platforms, there is no reason
to limit supported platforms to just Linux systems.
---
 pkgs/by-name/cl/clipper2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clipper2/package.nix b/pkgs/by-name/cl/clipper2/package.nix
index ea3383871433..cbcee8a3aa9a 100644
--- a/pkgs/by-name/cl/clipper2/package.nix
+++ b/pkgs/by-name/cl/clipper2/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/AngusJohnson/Clipper2";
     license = lib.licenses.boost;
     maintainers = [ lib.maintainers.cadkin ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
   };
 }
