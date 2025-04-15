From: "cr0n" <cr0n@cypherpunks.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] necesse-server: 0.31.1-17664948 -> 0.32.1-18110069
Date: Tue, 15 Apr 2025 10:44:22 +0000
Message-ID: <398830.patch.d30cd0670409@nixpkgs.nixlore.dev>
In-Reply-To: <398830@nixpkgs.nixlore.dev>
References: <398830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398830/commits/d30cd06704098aceab8866e90c78258bffa4d6da
X-GitHub-Login: n0rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

client release notes for this version:
https://store.steampowered.com/news/app/1169040/view/836088461785040068
---
 pkgs/by-name/ne/necesse-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
index 49cffba090e0..eab106307a0d 100644
--- a/pkgs/by-name/ne/necesse-server/package.nix
+++ b/pkgs/by-name/ne/necesse-server/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.31.1-17664948";
+  version = "0.32.1-18110069";
   urlVersion = lib.replaceStrings [ "." ] [ "-" ] version;
 
 in
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchzip {
     url = "https://necessegame.com/content/server/${urlVersion}/necesse-server-linux64-${urlVersion}.zip";
-    hash = "sha256-H7/fc3zkuEMuv9Uq00TLSLF4rT8+UWsofnuCFrmUtjU=";
+    hash = "sha256-qeFr4dl4MD2rMVD+PIu/3zcRvCWOT1Bj8JB0FWXP1Yw=";
   };
 
   # removing packaged jre since we use our own
