From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trealla: 3.15.27 -> 4.1.2
Date: Wed, 02 Dec 2026 04:30:03 +0000
Message-ID: <596421.patch.ca20ec939717@nixpkgs.nixlore.dev>
In-Reply-To: <596421@nixpkgs.nixlore.dev>
References: <596421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596421/commits/ca20ec939717907ab454fd443a7679f2dbd1aefd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trealla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trealla/package.nix b/pkgs/by-name/tr/trealla/package.nix
index 168dfddc343e..24ae6a441577 100644
--- a/pkgs/by-name/tr/trealla/package.nix
+++ b/pkgs/by-name/tr/trealla/package.nix
@@ -24,13 +24,13 @@ assert lib.elem lineEditingLibrary [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "trealla";
-  version = "3.15.27";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "trealla-prolog";
     repo = "trealla-prolog";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hzcs+nsEiW0x4Uht9BMnqQGIXRG6zq/2OP+JR0qqYpI=";
+    hash = "sha256-wa+czIR1PQysXHeH0vDhMfJ0IsmhKracXSfXySkHMiU=";
   };
 
   postPatch = ''
