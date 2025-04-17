From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] litebrowser: remove poco dependency
Date: Thu, 17 Apr 2025 00:40:11 +0000
Message-ID: <399346.patch.82ba7752c966@nixpkgs.nixlore.dev>
In-Reply-To: <399346@nixpkgs.nixlore.dev>
References: <399346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399346/commits/82ba7752c966ca93402915d706810012469f151c
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

litebrowser no longer depends on poco.
---
 pkgs/by-name/li/litebrowser/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/litebrowser/package.nix b/pkgs/by-name/li/litebrowser/package.nix
index 1dcaf8b4c436..94c822321427 100644
--- a/pkgs/by-name/li/litebrowser/package.nix
+++ b/pkgs/by-name/li/litebrowser/package.nix
@@ -7,7 +7,6 @@
   gtk3,
   gtkmm3,
   curl,
-  poco,
   gumbo, # litehtml dependency
 }:
 
@@ -32,7 +31,6 @@ stdenv.mkDerivation {
     gtk3
     gtkmm3
     curl
-    poco
     gumbo
   ];
 
