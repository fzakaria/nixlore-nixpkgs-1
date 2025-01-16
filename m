From: "Charlie Root" <charlie@charlieroot.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pay-respects: add bloxx12 to maintainers
Date: Thu, 16 Jan 2025 11:21:41 +0000
Message-ID: <374279.patch.026824ef9b88@nixpkgs.nixlore.dev>
In-Reply-To: <374279@nixpkgs.nixlore.dev>
References: <374279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374279/commits/026824ef9b88fb61666c3bae7ae14c4c5a67966e
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pay-respects/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index 754e39ab8114..84d4acd89e43 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -27,12 +27,14 @@ rustPlatform.buildRustPackage rec {
     openssl
   ];
 
-
   meta = {
     description = "Terminal command correction, alternative to `thefuck`, written in Rust";
     homepage = "https://codeberg.org/iff/pay-respects";
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ sigmasquadron ];
+    maintainers = with lib.maintainers; [
+      sigmasquadron
+      bloxx12
+    ];
     mainProgram = "pay-respects";
   };
 }
