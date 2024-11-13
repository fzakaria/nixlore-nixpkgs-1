From: "bodby" <49784526+bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] shantell-sans: update description
Date: Wed, 13 Nov 2024 08:55:36 +0000
Message-ID: <355623.patch.938abdccd183@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623/commits/938abdccd183330f848ab3a21756cae2f7d14788
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/data/fonts/shantell-sans/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/shantell-sans/default.nix b/pkgs/data/fonts/shantell-sans/default.nix
index 0595a74a1954..4e7dedafd062 100644
--- a/pkgs/data/fonts/shantell-sans/default.nix
+++ b/pkgs/data/fonts/shantell-sans/default.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://shantellsans.com/";
-    description = "A marker-style font built for creative expression, typographic play, and animation.";
+    description = "Marker-style font built for creative expression, typographic play, and animation";
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ bodby ];
     platforms = lib.platforms.all;
