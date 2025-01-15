From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove unnecessary CFLAG
Date: Wed, 15 Jan 2025 19:43:27 +0000
Message-ID: <374127.patch.2b2ee703c2b5@nixpkgs.nixlore.dev>
In-Reply-To: <374127@nixpkgs.nixlore.dev>
References: <374127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374127/commits/2b2ee703c2b569bb2e5ce4c366b1be7f644c6b14
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-file-browser/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ro/rofi-file-browser/package.nix b/pkgs/by-name/ro/rofi-file-browser/package.nix
index b6d7314feccf..9e37bf48e536 100644
--- a/pkgs/by-name/ro/rofi-file-browser/package.nix
+++ b/pkgs/by-name/ro/rofi-file-browser/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
   ROFI_PLUGINS_DIR = "$out/lib/rofi";
 
   env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-deprecated-declarations"
     "-Wno-incompatible-pointer-types"
   ];
 
