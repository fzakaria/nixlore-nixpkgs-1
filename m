From: "Mateus Alves" <98139059+redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] Update pkgs/by-name/sc/scalar/package.nix
Date: Sun, 04 May 2025 23:25:16 +0000
Message-ID: <404242.patch.96aa92bd8605@nixpkgs.nixlore.dev>
In-Reply-To: <404242@nixpkgs.nixlore.dev>
References: <404242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404242/commits/96aa92bd8605f747c0755ab0683d125a662995b7
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/sc/scalar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalar/package.nix b/pkgs/by-name/sc/scalar/package.nix
index 53fc8f15e610..80d8a7b2297b 100644
--- a/pkgs/by-name/sc/scalar/package.nix
+++ b/pkgs/by-name/sc/scalar/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "scalar";
-  version = "unstable-2025-05-04";
+  version = "0-unstable-2025-05-04";
 
   src = fetchurl {
     url = "https://download.scalar.com/linux/deb/x64";
