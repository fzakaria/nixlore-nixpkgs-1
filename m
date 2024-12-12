From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonDS: 1.0rc-unstable-2024-11-27 -> 1.0rc-unstable-2024-12-05
Date: Thu, 12 Dec 2024 19:39:03 +0000
Message-ID: <364697.patch.af8794857c18@nixpkgs.nixlore.dev>
In-Reply-To: <364697@nixpkgs.nixlore.dev>
References: <364697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364697/commits/af8794857c181c2552e71604e1a707b08938b138
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonDS/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index e7788eec987d..35ac06ebe2b1 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -27,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonDS";
-  version = "1.0rc-unstable-2024-11-27";
+  version = "1.0rc-unstable-2024-12-05";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "cba838dd52a8d163c59e312d75f451a04cea9b48";
-    hash = "sha256-0Pv2ARbQkYaGDQ7AMLlMdK1MjnsctPIIWxGz2XNTNmI=";
+    rev = "7d718ada390bc54749fa35389437147e1bbefae1";
+    hash = "sha256-Oh69L4yOSeEAAUjUupMN7cQbPEUjZ0M/5FmiBvsBGxw=";
   };
 
   nativeBuildInputs = [
