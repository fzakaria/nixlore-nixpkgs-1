From: "obsoleszenz" <obsoleszenz@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: 1.4.1 -> 1.4.2
Date: Wed, 14 May 2025 15:01:26 +0000
Message-ID: <407048.patch.0adda7d72d0b@nixpkgs.nixlore.dev>
In-Reply-To: <407048@nixpkgs.nixlore.dev>
References: <407048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407048/commits/0adda7d72d0b87c216b012b1e9762288759d838a
X-GitHub-Login: obsoleszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index afb0ab092652..2f71bf8d3506 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -74,11 +74,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "inkscape";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchurl {
     url = "https://inkscape.org/release/inkscape-${finalAttrs.version}/source/archive/xz/dl/inkscape-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-dHlqivThSg1dXBzFjT7B6m1IigQwbdbo0ywR8HSNcjI=";
+    sha256 = "sha256-IABTDHkX5SYMnoV1pxVP9pJmQ9IAZIfXFOMEqWPwx4I=";
   };
 
   # Inkscape hits the ARGMAX when linking on macOS. It appears to be
