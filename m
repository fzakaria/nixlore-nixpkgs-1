From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mvfst: 2024.11.18.00 -> 2024.12.16.00
Date: Wed, 01 May 2024 21:36:12 +0000
Message-ID: <308371.patch.ef18fdd1a23e@nixpkgs.nixlore.dev>
In-Reply-To: <308371@nixpkgs.nixlore.dev>
References: <308371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308371/commits/ef18fdd1a23e28f6386477852beb2201a25d9810
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mv/mvfst/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
index de686a269b51..0e1d1bb16920 100644
--- a/pkgs/by-name/mv/mvfst/package.nix
+++ b/pkgs/by-name/mv/mvfst/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mvfst";
-  version = "2024.11.18.00";
+  version = "2024.12.16.00";
 
   outputs = [
     "bin"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "mvfst";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-2Iqk6QshM8fVO65uIqrTbex7aj8ELNSzNseYEeNdzCY=";
+    hash = "sha256-n8Rweo94+IfHhEQZQSGP0qNAvy9O+nc0N7ESzjO/3gU=";
   };
 
   nativeBuildInputs = [
