From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rquickshare: 0.11.2 -> 0.11.3
Date: Wed, 08 Jan 2025 03:32:44 +0000
Message-ID: <372021.patch.535bd095e777@nixpkgs.nixlore.dev>
In-Reply-To: <372021@nixpkgs.nixlore.dev>
References: <372021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372021/commits/535bd095e7777a80252cd0d5ad918bf3b44815ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rq/rquickshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rq/rquickshare/package.nix b/pkgs/by-name/rq/rquickshare/package.nix
index 2e40ec4a4494..13d71cccdce4 100644
--- a/pkgs/by-name/rq/rquickshare/package.nix
+++ b/pkgs/by-name/rq/rquickshare/package.nix
@@ -5,10 +5,10 @@
 }:
 let
   pname = "rquickshare";
-  version = "0.11.2";
+  version = "0.11.3";
   src = fetchurl {
     url = "https://github.com/Martichou/rquickshare/releases/download/v${version}/r-quick-share-legacy_v${version}_glibc-2.31_amd64.AppImage";
-    hash = "sha256-VXYiYrTSedH8xFjuxbdplzVdfnO6s3ftY2I121Unlfw=";
+    hash = "sha256-SEAm4K00bdVaLEEF17EapbxtfSGBE2Kv1eIQ2GHsHdM=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
