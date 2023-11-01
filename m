From: "6t8k" <58048945+6t8k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poppler: 23.10.0 -> 23.11.0
Date: Wed, 01 Nov 2023 13:42:47 +0000
Message-ID: <264817.patch.2eb4da810ff7@nixpkgs.nixlore.dev>
In-Reply-To: <264817@nixpkgs.nixlore.dev>
References: <264817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264817/commits/2eb4da810ff71af2d236e7b5d21a6042faa0405d
X-GitHub-Login: 6t8k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.freedesktop.org/archives/poppler/2023-November/015580.html
---
 pkgs/development/libraries/poppler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 06a110680ebb..25a26e7fd2c6 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -48,13 +48,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "poppler-${suffix}";
-  version = "23.10.0"; # beware: updates often break cups-filters build, check scribus too!
+  version = "23.11.0"; # beware: updates often break cups-filters build, check scribus too!
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "https://poppler.freedesktop.org/poppler-${version}.tar.xz";
-    hash = "sha256-MaPf3qefSSJALTE3N0FaRNRNwU1rMX+VmnfFu6Bkfdk=";
+    hash = "sha256-+ZzKZ5nLnLbJL8Hg63hUe2EctzN1CrfLBHyw5sJGU5w=";
   };
 
   nativeBuildInputs = [
