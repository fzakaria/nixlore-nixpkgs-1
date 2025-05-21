From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optipng: 0.7.8 -> 7.9.1
Date: Wed, 21 May 2025 14:50:58 +0000
Message-ID: <409447.patch.3aac6e53a1bc@nixpkgs.nixlore.dev>
In-Reply-To: <409447@nixpkgs.nixlore.dev>
References: <409447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409447/commits/3aac6e53a1bc188e1d6417612cab5e78f6b2cf45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/optipng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/optipng/package.nix b/pkgs/by-name/op/optipng/package.nix
index 37fca666e857..af30a5770c62 100644
--- a/pkgs/by-name/op/optipng/package.nix
+++ b/pkgs/by-name/op/optipng/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation rec {
   pname = "optipng";
-  version = "0.7.8";
+  version = "7.9.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/optipng/optipng-${version}.tar.gz";
-    hash = "sha256-JaO9aEgfIVAsyqD0wT+E3PayAzjkxOjFHyzvvYUTOYw=";
+    hash = "sha256-wleb5YwsZtrp1jFU7cs9Qn/vZMsA7Ar/B5ydFW7Ebyk=";
   };
 
   buildInputs = [ libpng ];
