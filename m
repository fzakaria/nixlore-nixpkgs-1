From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt5.libqofono: 0.123 -> 0.124
Date: Wed, 01 Jan 2025 02:53:16 +0000
Message-ID: <369840.patch.07791c9a97e0@nixpkgs.nixlore.dev>
In-Reply-To: <369840@nixpkgs.nixlore.dev>
References: <369840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369840/commits/07791c9a97e05a4281e356fdcafa90099d847d57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libqofono/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libqofono/default.nix b/pkgs/development/libraries/libqofono/default.nix
index b79252cbbb5c..04acf0639767 100644
--- a/pkgs/development/libraries/libqofono/default.nix
+++ b/pkgs/development/libraries/libqofono/default.nix
@@ -12,13 +12,13 @@
 
 mkDerivation rec {
   pname = "libqofono";
-  version = "0.123";
+  version = "0.124";
 
   src = fetchFromGitHub {
     owner = "sailfishos";
     repo = "libqofono";
     rev = version;
-    hash = "sha256-Ml86wHejSDyR2ibamuzg14GZ5S7zHBgPC9K5G+sgtC0=";
+    hash = "sha256-fI7RS0V8wrsJ2AZAyjVgHmG+c13DXdo6xTjIlGbOHI8=";
   };
 
   patches = [
