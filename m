From: "stefan" <stefan@s00.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wmenu: 0.1.9-unstable-2025-03-01 -> 0.2.0
Date: Wed, 21 May 2025 20:44:37 +0000
Message-ID: <409543.patch.38724aa8849d@nixpkgs.nixlore.dev>
In-Reply-To: <409543@nixpkgs.nixlore.dev>
References: <409543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409543/commits/38724aa8849d9ac5c6f7941a81d9cc4552e561fb
X-GitHub-Login: sweiglbosker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmenu/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wm/wmenu/package.nix b/pkgs/by-name/wm/wmenu/package.nix
index 6dab92eaa079..b58af8aeb359 100644
--- a/pkgs/by-name/wm/wmenu/package.nix
+++ b/pkgs/by-name/wm/wmenu/package.nix
@@ -14,9 +14,9 @@
   scdoc,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wmenu";
-  version = "0.1.9-unstable-2025-03-01";
+  version = "0.2.0";
 
   strictDeps = true;
 
@@ -24,8 +24,8 @@ stdenv.mkDerivation {
     domain = "codeberg.org";
     owner = "adnano";
     repo = "wmenu";
-    rev = "fc69aa6e2bccca461a0bd0c10b448b64ccda1d42";
-    hash = "sha256-ZssptllD6LPQUinKZime9A1dZJ3CkQvp+DUmk+iyaOA=";
+    tag = finalAttrs.version;
+    hash = "sha256-JkKA3MUfRLsZWgvDyiYdqb8u4nGSfboL6Ecy7poPW1k=";
   };
 
   nativeBuildInputs = [
@@ -51,4 +51,4 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [ eken ];
     mainProgram = "wmenu";
   };
-}
+})
