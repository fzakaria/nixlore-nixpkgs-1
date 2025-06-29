From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] libxeddsa: 2.0.0 -> 2.0.1
Date: Sun, 29 Jun 2025 12:11:38 +0000
Message-ID: <420968.patch.8c1b297d9f97@nixpkgs.nixlore.dev>
In-Reply-To: <420968@nixpkgs.nixlore.dev>
References: <420968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420968/commits/8c1b297d9f9738b4b4ba9689b4cf00e06360719b
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0449b4bda4d91031193561d2a66c9fcc18c2ef02)
---
 pkgs/by-name/li/libxeddsa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxeddsa/package.nix b/pkgs/by-name/li/libxeddsa/package.nix
index 7b33a5a3f02a..123c8a070343 100644
--- a/pkgs/by-name/li/libxeddsa/package.nix
+++ b/pkgs/by-name/li/libxeddsa/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxeddsa";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "Syndace";
     repo = "libxeddsa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kdy+S51nQstRFGw5mIW3TW+WBNynHLpmFC1t6Mc02K4=";
+    hash = "sha256-4xBZ3Ul2Mm5fz/vfulFQmWC6+CQB/egiw7NsC/GrUyw=";
   };
 
   strictDeps = true;
