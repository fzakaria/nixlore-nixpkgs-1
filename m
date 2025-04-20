From: "Marcel" <47798787+Supermarcel10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] - Fixed build fial
Date: Sun, 20 Apr 2025 09:18:58 +0000
Message-ID: <400299.patch.fbede79b9a6b@nixpkgs.nixlore.dev>
In-Reply-To: <400299@nixpkgs.nixlore.dev>
References: <400299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400299/commits/fbede79b9a6bdde4781f8c7d7a075e611318676d
X-GitHub-Login: Supermarcel10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwuzla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bitwuzla/package.nix b/pkgs/by-name/bi/bitwuzla/package.nix
index 790373b38f9f..9900a69a7777 100644
--- a/pkgs/by-name/bi/bitwuzla/package.nix
+++ b/pkgs/by-name/bi/bitwuzla/package.nix
@@ -37,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     git
     ninja
     cmake
-    kissat
   ];
+
   buildInputs = [
     cadical
     cryptominisat
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     symfpu
     gmp
     zlib
-    kissat.lib
+    kissat
   ];
 
   mesonFlags = [
