From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gifsicle: 1.95 -> 1.96
Date: Thu, 27 Feb 2025 08:54:57 +0000
Message-ID: <385505.patch.f28d05b85eca@nixpkgs.nixlore.dev>
In-Reply-To: <385505@nixpkgs.nixlore.dev>
References: <385505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385505/commits/f28d05b85eca96ee3d06dd254f94ed5c55daf8bb
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.lcdf.org/gifsicle/changes.html
---
 pkgs/by-name/gi/gifsicle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gifsicle/package.nix b/pkgs/by-name/gi/gifsicle/package.nix
index 60f352844e5e..7290e8f086eb 100644
--- a/pkgs/by-name/gi/gifsicle/package.nix
+++ b/pkgs/by-name/gi/gifsicle/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gifsicle";
-  version = "1.95";
+  version = "1.96";
 
   src = fetchurl {
     url = "https://www.lcdf.org/gifsicle/gifsicle-${version}.tar.gz";
-    hash = "sha256-snEWRwCf0qExMPO+FgUy7UZTjnYr/A8CDepQYYp9yVA=";
+    hash = "sha256-/SPSeWgabf48FSZOM/NEBFs7pHPaTRn0nmelCZSwd/s=";
   };
 
   buildInputs = lib.optionals gifview [
