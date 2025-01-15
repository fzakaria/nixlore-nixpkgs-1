From: "Nobody_alias_N" <165517462+Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/by-name/ro/rofi-file-browser/package.nix
Date: Wed, 15 Jan 2025 19:43:26 +0000
Message-ID: <374127.patch.613698e82b7e@nixpkgs.nixlore.dev>
In-Reply-To: <374127@nixpkgs.nixlore.dev>
References: <374127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374127/commits/613698e82b7ee67ec20b8cc6e53b5e7afb839125
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nick Cao <nickcao@nichi.co>
---
 pkgs/by-name/ro/rofi-file-browser/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rofi-file-browser/package.nix b/pkgs/by-name/ro/rofi-file-browser/package.nix
index 84e84ad6f760..b6d7314feccf 100644
--- a/pkgs/by-name/ro/rofi-file-browser/package.nix
+++ b/pkgs/by-name/ro/rofi-file-browser/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
 
   ROFI_PLUGINS_DIR = "$out/lib/rofi";
 
-  NIX_CFLAGS_COMPILE = [
+  env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-deprecated-declarations"
     "-Wno-incompatible-pointer-types"
   ];
