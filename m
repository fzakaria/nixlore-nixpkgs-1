From: "Juergen Fitschen" <me@jue.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] horizon-eda: remove permissive compile flag
Date: Thu, 05 Jun 2025 16:23:21 +0000
Message-ID: <414276.patch.68eb808a9939@nixpkgs.nixlore.dev>
In-Reply-To: <414276@nixpkgs.nixlore.dev>
References: <414276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414276/commits/68eb808a9939d4a408b0c9ccb13bf2ac87077f87
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been solved upstream.
---
 pkgs/by-name/ho/horizon-eda/base.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ho/horizon-eda/base.nix b/pkgs/by-name/ho/horizon-eda/base.nix
index dc23456051ac..0e931ff743a7 100644
--- a/pkgs/by-name/ho/horizon-eda/base.nix
+++ b/pkgs/by-name/ho/horizon-eda/base.nix
@@ -56,9 +56,6 @@ rec {
   ];
 
   env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-fpermissive"
-    ];
   };
 
   CASROOT = opencascade-occt;
