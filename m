From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yaak: remove incorrect duplicate libsoup dependency
Date: Sun, 20 Apr 2025 11:09:56 +0000
Message-ID: <400316.patch.13f8a6715968@nixpkgs.nixlore.dev>
In-Reply-To: <400316@nixpkgs.nixlore.dev>
References: <400316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400316/commits/13f8a67159684d62639b91fb05da3a4b1e910af5
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaak/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
index 5ac65e3922ae..a9e64db116a2 100644
--- a/pkgs/by-name/ya/yaak/package.nix
+++ b/pkgs/by-name/ya/yaak/package.nix
@@ -11,7 +11,6 @@
   webkitgtk_4_1,
   glib,
   gtk3,
-  libsoup_2_4,
   openssl,
   pango,
   cairo,
@@ -59,7 +58,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     gtk3
     openssl
-    libsoup_2_4
     webkitgtk_4_1
     pango
     cairo
