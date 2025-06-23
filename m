From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxeddsa: 2.0.0 -> 2.0.1
Date: Mon, 23 Jun 2025 18:49:41 +0000
Message-ID: <419342.patch.465bf7f65a87@nixpkgs.nixlore.dev>
In-Reply-To: <419342@nixpkgs.nixlore.dev>
References: <419342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419342/commits/465bf7f65a87d0f798e46106aedbdd2ddbc50a3a
X-GitHub-Login: nixpkgs-ci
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
