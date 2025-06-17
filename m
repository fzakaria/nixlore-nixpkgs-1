From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] listen1: 2.32.0 -> 2.33.0
Date: Tue, 17 Jun 2025 19:42:34 +0000
Message-ID: <417637.patch.8e2b79500d59@nixpkgs.nixlore.dev>
In-Reply-To: <417637@nixpkgs.nixlore.dev>
References: <417637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417637/commits/8e2b79500d59b3b41a4de77a92e9c3d8f532102b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/listen1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/listen1/package.nix b/pkgs/by-name/li/listen1/package.nix
index 30f32f42b0e1..db06b72058f1 100644
--- a/pkgs/by-name/li/listen1/package.nix
+++ b/pkgs/by-name/li/listen1/package.nix
@@ -6,10 +6,10 @@
 
 let
   pname = "listen1";
-  version = "2.32.0";
+  version = "2.33.0";
   src = fetchurl {
     url = "https://github.com/listen1/listen1_desktop/releases/download/v${version}/listen1_${version}_linux_x86_64.AppImage";
-    hash = "sha256-+whoBVl3pg6pnM1DR7FiBFTU1i9MsauUnnU76mOF6Qk=";
+    hash = "sha256-RMpusz9bNrHpN23HrncjteiIGkLJgsP7FS2t7zD1Ud0=";
   };
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
