From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] sxwm: fixed missing ')' and applied suggested changes to the meta section
Date: Mon, 19 May 2025 12:09:56 +0000
Message-ID: <408696.patch.cd5043036726@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/cd504303672630762faf41bfed8be7e07eca5c21
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sxwm/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
index e62e54bd060d..9f54ac980228 100644
--- a/pkgs/by-name/sx/sxwm/package.nix
+++ b/pkgs/by-name/sx/sxwm/package.nix
@@ -28,9 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     homepage = "https://github.com/uint23/sxwm";
+    changelog = "https://github.com/uint23/sxwm/releases/tag/v${finalAttrs.version}";
     description = "Minimal. Fast. Configurable. Tiling Window Manager for X11";
-    license = licenses.mit;
-    maintainers = [ maintainers.Xano-verse ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.Xano-verse ];
+    platforms = lib.platforms.unix;
   };
-}
+})
