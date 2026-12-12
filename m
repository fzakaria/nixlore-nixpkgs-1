From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] xapp: 3.4.3 -> 3.4.4
Date: Sat, 12 Dec 2026 15:42:11 +0000
Message-ID: <601406.patch.61fdb35befca@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/61fdb35befcad3fe5bf539e3616287a663a538e1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/xapp/compare/3.4.3...3.4.4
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
