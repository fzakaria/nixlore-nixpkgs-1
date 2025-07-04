From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inform6: 6.42-r8 -> 6.42-r9
Date: Fri, 04 Jul 2025 12:46:27 +0000
Message-ID: <422406.patch.c30f1aaf45e5@nixpkgs.nixlore.dev>
In-Reply-To: <422406@nixpkgs.nixlore.dev>
References: <422406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422406/commits/c30f1aaf45e5a14db9f52633782639a8bc7d2dda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inform6/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inform6/package.nix b/pkgs/by-name/in/inform6/package.nix
index 9336a8f20f33..a2c51a6523b4 100644
--- a/pkgs/by-name/in/inform6/package.nix
+++ b/pkgs/by-name/in/inform6/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "inform6";
-  version = "6.42-r8";
+  version = "6.42-r9";
 
   src = fetchurl {
     url = "https://ifarchive.org/if-archive/infocom/compilers/inform6/source/inform-${version}.tar.gz";
-    sha256 = "sha256-Co3XNcr0LDGeEYTxIFmqTsaKm4q5VpLpVsTNnJHUX8o=";
+    sha256 = "sha256-aHYjqjdISnyUxtruDDWD0cHEOxBpvm3+TfNxtGofezQ=";
   };
 
   buildInputs = [ perl ];
