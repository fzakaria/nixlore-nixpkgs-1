From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] iwona: update homepage
Date: Sun, 05 Jan 2025 18:12:08 +0000
Message-ID: <371209.patch.3e071e122ab1@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/3e071e122ab13da7c3b33e949fec2288b1c35b97
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwona/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/iw/iwona/package.nix b/pkgs/by-name/iw/iwona/package.nix
index 49f6ffc13441..c6bb9fec58d7 100644
--- a/pkgs/by-name/iw/iwona/package.nix
+++ b/pkgs/by-name/iw/iwona/package.nix
@@ -20,7 +20,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     description = "Two-element sans-serif typeface, created by Małgorzata Budyta";
-    homepage = "https://jmn.pl/en/kurier-i-iwona/";
+    homepage = "https://jmn.pl/en/kurier/";
     # "[...] GUST Font License (GFL), which is a free license, legally
     # equivalent to the LaTeX Project Public # License (LPPL), version 1.3c or
     # later." - GUST website
