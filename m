From: "Anders Bennehag" <anders@bennehag.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prime-server: Expand `platforms` to include `darwin`
Date: Sat, 12 Jul 2025 00:53:21 +0000
Message-ID: <424475.patch.d2306173181b@nixpkgs.nixlore.dev>
In-Reply-To: <424475@nixpkgs.nixlore.dev>
References: <424475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424475/commits/d2306173181b517989e393dcde43b999055d690c
X-GitHub-Login: purew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package compiles fine on Apple ARM64 outside of NixOs
---
 pkgs/by-name/pr/prime-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prime-server/package.nix b/pkgs/by-name/pr/prime-server/package.nix
index 41bd6671019f..64ee8fa1d602 100644
--- a/pkgs/by-name/pr/prime-server/package.nix
+++ b/pkgs/by-name/pr/prime-server/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/kevinkreiser/prime_server";
     license = licenses.bsd2;
     maintainers = [ maintainers.Thra11 ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
