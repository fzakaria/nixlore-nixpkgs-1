From: "unlsycn" <unlsycn@unlsycn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: 0.12.0 -> 0.12.2
Date: Mon, 11 Nov 2024 12:59:06 +0000
Message-ID: <355200.patch.05567a264395@nixpkgs.nixlore.dev>
In-Reply-To: <355200@nixpkgs.nixlore.dev>
References: <355200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355200/commits/05567a2643951a48c2d82a47a8fea5a384437af4
X-GitHub-Login: unlsycn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: unlsycn <unlsycn@unlsycn.com>
---
 pkgs/by-name/mi/mill/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index c7b602ccdab6..e5aa59546be2 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mill";
-  version = "0.12.0";
+  version = "0.12.2";
 
   src = fetchurl {
     url = "https://github.com/com-lihaoyi/mill/releases/download/${finalAttrs.version}/${finalAttrs.version}-assembly";
-    hash = "sha256-y4KtBZ1P6TmKaIL2K+MVvn5zX8nOxLjaJkeXCb4SjM8=";
+    hash = "sha256-F2ZBywZOdrrDPgpBCXkMrelZEzzqceTQuH3ww8IH4Ns=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
