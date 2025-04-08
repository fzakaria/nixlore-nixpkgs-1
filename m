From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yazi: replace optional svg dependency
Date: Tue, 08 Apr 2025 15:42:44 +0000
Message-ID: <397148.patch.9f287160e462@nixpkgs.nixlore.dev>
In-Reply-To: <397148@nixpkgs.nixlore.dev>
References: <397148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397148/commits/9f287160e462d9c7ce49e84e9e50d87add053473
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace imagemagick with resvg
for reference see:
https://github.com/NixOS/nixpkgs/pull/397092#issuecomment-2786796919

yazi: add optional dependency `resvg`
---
 pkgs/by-name/ya/yazi/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index de7be8884cc6..064af2c2ffa1 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -14,8 +14,9 @@
     ripgrep
     fzf
     zoxide
-    imagemagick
+    resvg
     chafa
+    resvg
   ],
 
   # deps
@@ -31,8 +32,9 @@
   ripgrep,
   fzf,
   zoxide,
-  imagemagick,
+  resvg,
   chafa,
+  resvg,
 
   settings ? { },
   plugins ? { },
