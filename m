From: "Enrico Fasoli" <enrico.fasoli1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: 0.43.0 -> 0.43.5
Date: Fri, 29 Nov 2024 16:51:29 +0000
Message-ID: <360159.patch.4fb075dea741@nixpkgs.nixlore.dev>
In-Reply-To: <360159@nixpkgs.nixlore.dev>
References: <360159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360159/commits/4fb075dea7410600aa45cad7313b966b90d48145
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 57264dba1359..a0ac41b0350a 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -8,11 +8,11 @@
 }:
 let
   pname = "cursor";
-  version = "0.43.0";
+  version = "0.43.5";
   appKey = "230313mzl4w4u92";
   src = fetchurl {
-    url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.43.0-build-24112423a8e6ct7-x86_64.AppImage";
-    hash = "sha256-IcAUXGSMHxGd5Ak4cYA9/2YYg8UA+cRBGgnOupDuRXs=";
+    url = "https://download.todesktop.com/230313mzl4w4u92/cursor-0.43.5-build-241127pdg4cnbu2-x86_64.AppImage";
+    hash = "sha256-cDXYElWUQwJ/fd9PrMs5KEbjd9N3mb1b9f1kqa3bil0=";
   };
   appimageContents = appimageTools.extractType2 { inherit version pname src; };
 in
