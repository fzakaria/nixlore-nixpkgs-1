From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] gettext: 0.22.2 -> 0.22.3
Date: Thu, 28 Mar 2024 03:55:17 +0000
Message-ID: <299647.patch.54c807556eef@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647/commits/54c807556eeff8b501b1197eb04beefe5791a1e8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gettext/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
index eacd1c03a4ed..2c996cea052f 100644
--- a/pkgs/by-name/ge/gettext/package.nix
+++ b/pkgs/by-name/ge/gettext/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: ({
   pname = "gettext";
-  version = "0.22.2";
+  version = "0.22.3";
 
   src = fetchurl {
     url = "mirror://gnu/gettext/gettext-${finalAttrs.version}.tar.gz";
-    hash = "sha256-qZZiuvwcxoPsd0CES0ZcfzDMsESWfxV/dGl9+akwaw4=";
+    hash = "sha256-g5omCyMUumYnTa59JF7Bn84ZCjqmeGm/MTVMtVjfQsc=";
   };
 
   patches = [
