From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] guacamole-server: unbreak, update CFLAGS
Date: Sun, 29 Jun 2025 17:09:56 +0000
Message-ID: <421060.patch.c757b757a98e@nixpkgs.nixlore.dev>
In-Reply-To: <421060@nixpkgs.nixlore.dev>
References: <421060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421060/commits/c757b757a98e2a2c135799d937e389dcfdc2cf99
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guacamole-server/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gu/guacamole-server/package.nix b/pkgs/by-name/gu/guacamole-server/package.nix
index 9b4411f084e6..884c28a9afde 100644
--- a/pkgs/by-name/gu/guacamole-server/package.nix
+++ b/pkgs/by-name/gu/guacamole-server/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   NIX_CFLAGS_COMPILE = [
     "-Wno-error=format-truncation"
     "-Wno-error=format-overflow"
+    "-Wno-error=deprecated-declarations"
   ];
 
   strictDeps = true;
