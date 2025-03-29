From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vial: 0.7.1 -> 0.7.2
Date: Sat, 29 Mar 2025 08:43:05 +0000
Message-ID: <394219.patch.7b163e205808@nixpkgs.nixlore.dev>
In-Reply-To: <394219@nixpkgs.nixlore.dev>
References: <394219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394219/commits/7b163e205808da4e9f6c47a6ccce18d5ad03d466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vial/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vial/package.nix b/pkgs/by-name/vi/vial/package.nix
index 327da518da95..8f551bafef96 100644
--- a/pkgs/by-name/vi/vial/package.nix
+++ b/pkgs/by-name/vi/vial/package.nix
@@ -4,12 +4,12 @@
   appimageTools,
 }:
 let
-  version = "0.7.1";
+  version = "0.7.2";
   pname = "Vial";
 
   src = fetchurl {
     url = "https://github.com/vial-kb/vial-gui/releases/download/v${version}/${pname}-v${version}-x86_64.AppImage";
-    hash = "sha256-pOcrxZ6vbnbdE/H4Kxufxm/ZovaYBXjFpVpKZYV7f3c=";
+    hash = "sha256-bWmKNKCrXzyNj7zYdEX+lfITdIernTp/WxFJnd1RRYU=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
