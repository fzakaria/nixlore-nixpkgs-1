From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nu_scripts: 0-unstable-2024-10-03 -> 0-unstable-2024-11-10
Date: Wed, 13 Nov 2024 19:59:27 +0000
Message-ID: <355744.patch.bb0412738134@nixpkgs.nixlore.dev>
In-Reply-To: <355744@nixpkgs.nixlore.dev>
References: <355744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355744/commits/bb041273813478ed4901bb9f9a3cc306b3f5b641
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nu_scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nu_scripts/package.nix b/pkgs/by-name/nu/nu_scripts/package.nix
index a4ca9df62065..5b15f4a3db8f 100644
--- a/pkgs/by-name/nu/nu_scripts/package.nix
+++ b/pkgs/by-name/nu/nu_scripts/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "nu_scripts";
-  version = "0-unstable-2024-10-03";
+  version = "0-unstable-2024-11-10";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = pname;
-    rev = "743ccc08ee9b46703b1afaf4d77b59bf723a6d41";
-    hash = "sha256-4vGUZtDkywHIc1sgu5jU+95rQfl9B2eoGWzfH7xSMac=";
+    rev = "1ed7ef9401f3793fb946ef3add82f05f091299ff";
+    hash = "sha256-ee06x4Txa58vHEheyYoLx/KOX3Y6Np3HDgK/BZI5Dfw=";
   };
 
   installPhase = ''
