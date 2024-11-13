From: "bodby" <49784526+bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] shantell-sans: update meta
Date: Wed, 13 Nov 2024 08:55:34 +0000
Message-ID: <355623.patch.ac75a7b78524@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623/commits/ac75a7b78524a4b6929d40e7bea42b562eb72a62
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/data/fonts/shantell-sans/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
index f90b019e6fbf..cfef19fb8ee1 100644
--- a/pkgs/data/fonts/shantell-sans/default.nix
+++ b/pkgs/data/fonts/shantell-sans/default.nix
@@ -22,11 +22,11 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://shantellsans.com/";
     description = "A marker-style font built for creative expression, typographic play, and animation.";
-    license = licenses.ofl;
-    maintainers = [ maintainers.bodby ];
-    platforms = platforms.all;
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ bodby ];
+    platforms = lib.platforms.all;
   };
 }
