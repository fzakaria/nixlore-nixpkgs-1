From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] fping: 5.5 -> 5.6
Date: Fri, 11 Dec 2026 15:51:58 +0000
Message-ID: <600860.patch.69a090ad40b9@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/69a090ad40b971ebbe422037d6cf3bd87b7ea01e
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fping/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fp/fping/package.nix b/pkgs/by-name/fp/fping/package.nix
index 2fe6932db5aa..fd4b8a2eb887 100644
--- a/pkgs/by-name/fp/fping/package.nix
+++ b/pkgs/by-name/fp/fping/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fping";
-  version = "5.5";
+  version = "5.6";
 
   src = fetchurl {
     url = "https://www.fping.org/dist/fping-${finalAttrs.version}.tar.gz";
-    hash = "sha256-FcTjK2xV/xBbr+A+jJHHyhsu2jG/mnEnMmu4eIfuGP4=";
+    hash = "sha256-+1oV4a1c6PKHOD2YW6GIGMg9JGDHpd9PZbI2IwADXZM=";
   };
 
   configureFlags = [
