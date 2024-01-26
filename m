From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bulk-extractor: add support for more optional libraries
Date: Fri, 26 Jan 2024 06:43:45 +0000
Message-ID: <283930.patch.058260d0f2e4@nixpkgs.nixlore.dev>
In-Reply-To: <283930@nixpkgs.nixlore.dev>
References: <283930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283930/commits/058260d0f2e4f1736efdf7fa463101e68c11b8bf
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulk-extractor/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/bu/bulk-extractor/package.nix b/pkgs/by-name/bu/bulk-extractor/package.nix
index d15f4eaeedb1..1c2027ea5381 100644
--- a/pkgs/by-name/bu/bulk-extractor/package.nix
+++ b/pkgs/by-name/bu/bulk-extractor/package.nix
@@ -2,11 +2,20 @@
 , stdenv
 , fetchFromGitHub
 , autoreconfHook
+
 , exiv2
 , flex
+, git
 , libewf
+, libgcrypt
+, libgpg-error
+, libpcap
+, libuuid
 , libxml2
+, ncurses
 , openssl
+, sqlite
+, termcap
 , tre
 , zlib
 }:
@@ -28,9 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     exiv2
     flex
+    git
     libewf
+    libgcrypt
+    libgpg-error
+    libpcap
+    libuuid
     libxml2
+    ncurses
     openssl
+    sqlite
+    termcap
     tre
     zlib
   ];
