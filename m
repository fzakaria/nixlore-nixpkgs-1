From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2024-08-15 -> 1.21.1-unstable-2024-09-03
Date: Sat, 24 Aug 2024 11:35:39 +0000
Message-ID: <336993.patch.7d1b65c5cdad@nixpkgs.nixlore.dev>
In-Reply-To: <336993@nixpkgs.nixlore.dev>
References: <336993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336993/commits/7d1b65c5cdadf38c00e97a4dd869740c6b3a0352
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ipxe/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
index dce23ff8f9af..8987f193a797 100644
--- a/pkgs/tools/misc/ipxe/default.nix
+++ b/pkgs/tools/misc/ipxe/default.nix
@@ -33,7 +33,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "ipxe";
-  version = "1.21.1-unstable-2024-08-15";
+  version = "1.21.1-unstable-2024-09-03";
 
   nativeBuildInputs = [ gnu-efi mtools openssl perl xorriso xz ] ++ lib.optional stdenv.hostPlatform.isx86 syslinux;
   depsBuildBuild = [ buildPackages.stdenv.cc ];
@@ -43,8 +43,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "950f6b5861d8d6b247b37e4e1401d26d8f908ee8";
-    hash = "sha256-Zf2ZblKUyKPo0YdzQFeCEAnYkvWDsmuTS9htvSybpXo=";
+    rev = "804f35cb5a6ac7d35912822372b74fd8856f850b";
+    hash = "sha256-oijimGYC6t46f1eDdtzIwjZ/HPFuuEfDPRibkeALOws=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
