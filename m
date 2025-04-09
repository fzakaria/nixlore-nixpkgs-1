From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vial: 0.7.2 -> 0.7.3
Date: Wed, 09 Apr 2025 06:37:41 +0000
Message-ID: <397294.patch.497e0eab1286@nixpkgs.nixlore.dev>
In-Reply-To: <397294@nixpkgs.nixlore.dev>
References: <397294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397294/commits/497e0eab1286e2b335d4d10cf304b4bd33b14187
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vial/package.nix b/pkgs/by-name/vi/vial/package.nix
index 8f551bafef96..035be0c5c03f 100644
--- a/pkgs/by-name/vi/vial/package.nix
+++ b/pkgs/by-name/vi/vial/package.nix
@@ -4,12 +4,12 @@
   appimageTools,
 }:
 let
-  version = "0.7.2";
+  version = "0.7.3";
   pname = "Vial";
 
   src = fetchurl {
     url = "https://github.com/vial-kb/vial-gui/releases/download/v${version}/${pname}-v${version}-x86_64.AppImage";
-    hash = "sha256-bWmKNKCrXzyNj7zYdEX+lfITdIernTp/WxFJnd1RRYU=";
+    hash = "sha256-tdSJjmf1IUQ1S7V90dTVgWJDOAuBsiUTUz0QV6LPlqo=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
