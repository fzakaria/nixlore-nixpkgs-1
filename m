From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teetertorture: enable darwin builds
Date: Thu, 03 Jul 2025 16:32:14 +0000
Message-ID: <422140.patch.c7e2a4b4c6a8@nixpkgs.nixlore.dev>
In-Reply-To: <422140@nixpkgs.nixlore.dev>
References: <422140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422140/commits/c7e2a4b4c6a8beb4dd82b1ffbdcba04de97bcb65
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No additional changes seem to be needed.
---
 pkgs/by-name/te/teetertorture/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teetertorture/package.nix b/pkgs/by-name/te/teetertorture/package.nix
index ca697191d19a..b5d8051142a2 100644
--- a/pkgs/by-name/te/teetertorture/package.nix
+++ b/pkgs/by-name/te/teetertorture/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.newbreedsoftware.com/teetertorture/";
     description = "Simple shooting game with your cannon is sitting atop a teeter totter";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (SDL.meta) platforms;
     mainProgram = "teetertorture";
   };
 }
