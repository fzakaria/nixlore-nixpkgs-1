From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texpresso: 0-unstable-2025-01-29 -> 0-unstable-2025-02-07
Date: Wed, 19 Feb 2025 20:58:46 +0000
Message-ID: <383478.patch.c40b44f5568e@nixpkgs.nixlore.dev>
In-Reply-To: <383478@nixpkgs.nixlore.dev>
References: <383478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383478/commits/c40b44f5568edefb760a42ccb6217c6e1e394556
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texpresso/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texpresso/default.nix b/pkgs/tools/typesetting/tex/texpresso/default.nix
index 17f27483b7a6..eb06ea1058df 100644
--- a/pkgs/tools/typesetting/tex/texpresso/default.nix
+++ b/pkgs/tools/typesetting/tex/texpresso/default.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation rec {
   pname = "texpresso";
-  version = "0-unstable-2025-01-29";
+  version = "0-unstable-2025-02-07";
 
   postPatch = ''
     substituteInPlace Makefile \
@@ -42,8 +42,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "let-def";
     repo = "texpresso";
-    rev = "c42a5912f501f180984840fa8adf9ffc09c5ac13";
-    hash = "sha256-T/vou7OcGtNoodCrznmjBLxg6ZAFDCjhpYgNyZaf44g=";
+    rev = "6bc40355ec9e3baf67d5a1c768ba62f50b18d606";
+    hash = "sha256-sBXn/F7bBU2fsEPvH0//fjCQ3PwOodcIhCcvR76BdBQ=";
   };
 
   buildFlags = [ "texpresso" ];
