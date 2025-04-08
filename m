From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "yazi: replace optional svg dependency"
Date: Tue, 08 Apr 2025 15:42:45 +0000
Message-ID: <397148.patch.62b85ed7a4a1@nixpkgs.nixlore.dev>
In-Reply-To: <397148@nixpkgs.nixlore.dev>
References: <397148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397148/commits/62b85ed7a4a1e5cf167b83e28e603fe876d9bc76
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit aa7fc651bb09f2654398a501c6b67a12cc2b05b1.
---
 pkgs/by-name/ya/yazi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index 064af2c2ffa1..7b45631d0b2d 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -14,7 +14,7 @@
     ripgrep
     fzf
     zoxide
-    resvg
+    imagemagick
     chafa
     resvg
   ],
@@ -32,7 +32,7 @@
   ripgrep,
   fzf,
   zoxide,
-  resvg,
+  imagemagick,
   chafa,
   resvg,
 
