From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quba: 1.4.0 -> 1.4.2
Date: Mon, 02 Dec 2024 03:03:00 +0000
Message-ID: <360955.patch.cdd53bc4a8cb@nixpkgs.nixlore.dev>
In-Reply-To: <360955@nixpkgs.nixlore.dev>
References: <360955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360955/commits/cdd53bc4a8cb3991e2687b4d5caf3138377bfebd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quba/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quba/package.nix b/pkgs/by-name/qu/quba/package.nix
index cfd80c6bdbe8..e6c0728f45d1 100644
--- a/pkgs/by-name/qu/quba/package.nix
+++ b/pkgs/by-name/qu/quba/package.nix
@@ -5,13 +5,13 @@
 }:
 
 let
-  version = "1.4.0";
+  version = "1.4.2";
   pname = "quba";
   name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/ZUGFeRD/quba-viewer/releases/download/v${version}/Quba-${version}.AppImage";
-    hash = "sha256-EsTF7W1np5qbQQh3pdqsFe32olvGK3AowGWjqHPEfoM=";
+    hash = "sha256-3goMWN5GeQaLJimUKbjozJY/zJmqc9Mvy2+6bVSt1p0=";
   };
 
   appimageContents = appimageTools.extractType1 { inherit name src; };
