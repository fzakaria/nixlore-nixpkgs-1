From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xapp: 3.4.3 -> 3.4.4
Date: Fri, 11 Dec 2026 18:54:50 +0000
Message-ID: <600959.patch.aa12daf84198@nixpkgs.nixlore.dev>
In-Reply-To: <600959@nixpkgs.nixlore.dev>
References: <600959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600959/commits/aa12daf841986d904e95892d8e569f0c48c274bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xapp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xapp/package.nix b/pkgs/by-name/xa/xapp/package.nix
index 10146537ec94..c34a1708e3ef 100644
--- a/pkgs/by-name/xa/xapp/package.nix
+++ b/pkgs/by-name/xa/xapp/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xapp";
-  version = "3.4.3";
+  version = "3.4.4";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "xapp";
     rev = finalAttrs.version;
-    hash = "sha256-3uBBZ2DZtew/MKwavu5jxqEToK0MIa8SNgxeVAARBek=";
+    hash = "sha256-HEiJB8r8O5O6KsMuN7yqbfjzYVCk39EjjIbbS9nUkRs=";
   };
 
   # Recommended by upstream, which enables the build of xapp-debug.
