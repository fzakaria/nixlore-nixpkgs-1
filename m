From: "Rhys-T" <108157737+Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vectoroids: enable darwin builds
Date: Thu, 03 Jul 2025 16:32:13 +0000
Message-ID: <422140.patch.31b6c5cfff89@nixpkgs.nixlore.dev>
In-Reply-To: <422140@nixpkgs.nixlore.dev>
References: <422140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422140/commits/31b6c5cfff89281ec687424f79a4306f1edc98b1
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No additional changes seem to be needed.
---
 pkgs/by-name/ve/vectoroids/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vectoroids/package.nix b/pkgs/by-name/ve/vectoroids/package.nix
index 9d3bc9f943ff..df54dcff0c71 100644
--- a/pkgs/by-name/ve/vectoroids/package.nix
+++ b/pkgs/by-name/ve/vectoroids/package.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     description = "Clone of the classic arcade game Asteroids by Atari";
     mainProgram = "vectoroids";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
+    inherit (SDL.meta) platforms;
   };
 }
