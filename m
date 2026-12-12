From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] nemo: 6.8.5 -> 6.8.6
Date: Sat, 12 Dec 2026 15:42:05 +0000
Message-ID: <601406.patch.a7b2c9eae92f@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/a7b2c9eae92fb33981203738c2daacaea3e98a10
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/nemo/compare/6.8.5...6.8.6
---
 pkgs/by-name/ne/nemo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nemo/package.nix b/pkgs/by-name/ne/nemo/package.nix
index c22c8ee460c7..96f1e7d291cc 100644
--- a/pkgs/by-name/ne/nemo/package.nix
+++ b/pkgs/by-name/ne/nemo/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nemo";
-  version = "6.8.5";
+  version = "6.8.6";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "nemo";
     rev = finalAttrs.version;
-    hash = "sha256-Xop7ODd3nKr7rxVD4EwfdbA6Y8DYmpV1Dfejh0Sb39Y=";
+    hash = "sha256-WqPr6/LVo9NIGmsjvA6HqUqjX+uyBOh+x6arBEFtcbI=";
   };
 
   patches = [
