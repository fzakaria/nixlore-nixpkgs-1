From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hamlib_4: 4.6 -> 4.6.2
Date: Thu, 17 Apr 2025 07:43:50 +0000
Message-ID: <399408.patch.de317d98eaac@nixpkgs.nixlore.dev>
In-Reply-To: <399408@nixpkgs.nixlore.dev>
References: <399408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399408/commits/de317d98eaacdab3631c07fa91fcd10f88a348ca
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hamlib/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/hamlib/4.nix b/pkgs/development/libraries/hamlib/4.nix
index f4747960c022..385e29666764 100644
--- a/pkgs/development/libraries/hamlib/4.nix
+++ b/pkgs/development/libraries/hamlib/4.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "hamlib";
-  version = "4.6";
+  version = "4.6.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/hamlib/hamlib-${version}.tar.gz";
-    hash = "sha256-b4c1ebxODvTlQDE+wqzU8Zi1UQ192Tl6SuaP6P8g0Wc=";
+    hash = "sha256-sqxz9E3RFh6V/e5slSdhRHV2R7+S1/2zae4v5B7Ueug=";
   };
 
   strictDeps = true;
