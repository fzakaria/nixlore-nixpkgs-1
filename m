From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] gettext: 0.22.1 -> 0.22.2
Date: Thu, 28 Mar 2024 03:55:16 +0000
Message-ID: <299647.patch.8bd736ce9fa4@nixpkgs.nixlore.dev>
In-Reply-To: <299647@nixpkgs.nixlore.dev>
References: <299647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299647/commits/8bd736ce9fa449ba7799f590c67862d1cde182a8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gettext/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gettext/package.nix b/pkgs/by-name/ge/gettext/package.nix
index 81d79f6455ed..eacd1c03a4ed 100644
--- a/pkgs/by-name/ge/gettext/package.nix
+++ b/pkgs/by-name/ge/gettext/package.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: ({
   pname = "gettext";
-  version = "0.22.1";
+  version = "0.22.2";
 
   src = fetchurl {
     url = "mirror://gnu/gettext/gettext-${finalAttrs.version}.tar.gz";
-    hash = "sha256-5QmVOYjotLPmRW+q2prpDudLCbRC6wbLfL4Ilhf7rYU=";
+    hash = "sha256-qZZiuvwcxoPsd0CES0ZcfzDMsESWfxV/dGl9+akwaw4=";
   };
 
   patches = [
