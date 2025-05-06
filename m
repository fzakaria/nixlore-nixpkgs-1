From: "stas-badzi" <151390437+stas-badzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] doas-keepenv: refector
Date: Tue, 06 May 2025 17:25:44 +0000
Message-ID: <404690.patch.3f7c6f0a5c2e@nixpkgs.nixlore.dev>
In-Reply-To: <404690@nixpkgs.nixlore.dev>
References: <404690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404690/commits/3f7c6f0a5c2ef9d30a28425dae77160fe610af28
X-GitHub-Login: stas-badzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doas-keepenv/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/doas-keepenv/package.nix b/pkgs/by-name/do/doas-keepenv/package.nix
index ddebd462b393..f562e4bc145e 100644
--- a/pkgs/by-name/do/doas-keepenv/package.nix
+++ b/pkgs/by-name/do/doas-keepenv/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  bash,
   coreutils,
   doas,
   makeWrapper,
@@ -13,7 +12,7 @@ stdenv.mkDerivation {
   version = "1.0";
 
   src = fetchurl {
-    url = "https://github.com/stas-badzi/doas-keepenv/archive/refs/tags/1.0.tar.gz";
+    url = "https://github.com/stas-badzi/doas-keepenv/archive/refs/tags/${version}.tar.gz";
     sha256 = "sha256:15xh3dgw78v6mfgkqv6mphpw0bxxbg7jqrpkb4y5151a9xjc9962";
   };
 
