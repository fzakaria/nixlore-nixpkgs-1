From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freesweep: add sanana as maintainer
Date: Tue, 14 Jan 2025 18:19:41 +0000
Message-ID: <373800.patch.d43db7865db3@nixpkgs.nixlore.dev>
In-Reply-To: <373800@nixpkgs.nixlore.dev>
References: <373800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373800/commits/d43db7865db390dcb7f840d00d4442d11d98b91f
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freesweep/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fr/freesweep/package.nix b/pkgs/by-name/fr/freesweep/package.nix
index 9fff2fa59719..712bede171b2 100644
--- a/pkgs/by-name/fr/freesweep/package.nix
+++ b/pkgs/by-name/fr/freesweep/package.nix
@@ -55,12 +55,12 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Console minesweeper-style game written in C for Unix-like systems";
     mainProgram = "freesweep";
     homepage = "https://github.com/rwestlund/freesweep";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ sanana ];
+    platforms = lib.platforms.unix;
   };
 }
