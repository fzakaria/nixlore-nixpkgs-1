From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipxe: 1.21.1-unstable-2025-03-27 -> 1.21.1-unstable-2025-04-25
Date: Tue, 08 Apr 2025 00:15:49 +0000
Message-ID: <396952.patch.edc5f86600ae@nixpkgs.nixlore.dev>
In-Reply-To: <396952@nixpkgs.nixlore.dev>
References: <396952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396952/commits/edc5f86600ae45e2e27ac4b856a2b5af2f0030ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipxe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/ipxe/package.nix b/pkgs/by-name/ip/ipxe/package.nix
index 683af773a1ed..d7ea15672759 100644
--- a/pkgs/by-name/ip/ipxe/package.nix
+++ b/pkgs/by-name/ip/ipxe/package.nix
@@ -48,7 +48,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ipxe";
-  version = "1.21.1-unstable-2025-03-27";
+  version = "1.21.1-unstable-2025-04-25";
 
   nativeBuildInputs = [
     mtools
@@ -65,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ipxe";
     repo = "ipxe";
-    rev = "09fbebc084bddcb5bc7277f1644154ab35e6a334";
-    hash = "sha256-7F7SYSvSiY23xZbiJdzjiSDMnfeB4gWNodlHVgm9MyE=";
+    rev = "4c8bf666f4afb578645269a5a81431d784fad771";
+    hash = "sha256-9yxUArp1kKA8deCnaHJkOnrL4Ox08u/7/VxCQjOUkvY=";
   };
 
   # Calling syslinux on a FAT image isn't going to work on Aarch64.
