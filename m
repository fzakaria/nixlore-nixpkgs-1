From: "Gratian Sekulski" <gratian+github@mail.sekulski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre2: 10.44 -> 10.45
Date: Fri, 28 Mar 2025 08:34:15 +0000
Message-ID: <393930.patch.9fdf91d22791@nixpkgs.nixlore.dev>
In-Reply-To: <393930@nixpkgs.nixlore.dev>
References: <393930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393930/commits/9fdf91d22791900236164740ab3dcdb1fd563f74
X-GitHub-Login: gsekulski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/PCRE2Project/pcre2/blob/pcre2-10.45/NEWS
---
 pkgs/development/libraries/pcre2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 3667510d9a10..ae9070a428a4 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pcre2";
-  version = "10.44";
+  version = "10.45";
 
   src = fetchurl {
     url = "https://github.com/PhilipHazel/pcre2/releases/download/pcre2-${version}/pcre2-${version}.tar.bz2";
-    hash = "sha256-008C4RPPcZOh6/J3DTrFJwiNSF1OBH7RDl0hfG713pY=";
+    hash = "sha256-IVR/NRYSDHVZflswqZLielkqMZULUUDnuL/ePxkgM8Q=";
   };
 
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
