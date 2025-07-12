From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "kdePackages.kimageformats: temporarily disable libavif support"
Date: Sat, 12 Jul 2025 19:00:10 +0000
Message-ID: <424658.patch.0874bc72c185@nixpkgs.nixlore.dev>
In-Reply-To: <424658@nixpkgs.nixlore.dev>
References: <424658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424658/commits/0874bc72c18555e7c6bc8d9bdeb664130a7edfed
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2c91b7b6b8eb9910d5877d9cc270d197b4b2e8db.
---
 pkgs/kde/frameworks/kimageformats/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/kde/frameworks/kimageformats/default.nix b/pkgs/kde/frameworks/kimageformats/default.nix
index 3ec166b8c061..71e6d884af98 100644
--- a/pkgs/kde/frameworks/kimageformats/default.nix
+++ b/pkgs/kde/frameworks/kimageformats/default.nix
@@ -15,8 +15,7 @@ mkKdeDerivation {
   extraBuildInputs = [
     libheif
     libjxl
-    # FIXME: cmake files are broken, disabled for now
-    # libavif
+    libavif
     libraw
     openexr
   ];
