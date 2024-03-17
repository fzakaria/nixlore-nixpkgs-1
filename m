From: "Martin Madsen" <mj@factbird.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno: add giflib build dependency
Date: Sun, 17 Mar 2024 15:42:56 +0000
Message-ID: <296681.patch.8b76edfb8711@nixpkgs.nixlore.dev>
In-Reply-To: <296681@nixpkgs.nixlore.dev>
References: <296681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296681/commits/8b76edfb871198bc9206ced400d819968b70f7fc
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
index 9c4069b41bc8..e5e2ae40c49c 100644
--- a/pkgs/by-name/br/bruno/package.nix
+++ b/pkgs/by-name/br/bruno/package.nix
@@ -13,6 +13,7 @@
 , pixman
 , cairo
 , pango
+, giflib
 , npm-lockfile-fix
 , overrideSDK
 , darwin
@@ -55,6 +56,7 @@ buildNpmPackage' rec {
     pixman
     cairo
     pango
+    giflib
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk_11_0.frameworks.CoreText
   ];
