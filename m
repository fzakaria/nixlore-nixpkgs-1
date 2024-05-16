From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2024.98.119300 -> 2024.137.123457
Date: Thu, 16 May 2024 09:59:32 +0000
Message-ID: <312166.patch.1add7645ca23@nixpkgs.nixlore.dev>
In-Reply-To: <312166@nixpkgs.nixlore.dev>
References: <312166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312166/commits/1add7645ca23d66e6965004270557d9338fa3b28
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/twingate.nix    | 2 +-
 pkgs/applications/networking/twingate/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
index 94339d8c217a..6874b1c18b57 100644
--- a/nixos/modules/services/networking/twingate.nix
+++ b/nixos/modules/services/networking/twingate.nix
@@ -5,7 +5,7 @@ let
 in
 {
   options.services.twingate = {
-    enable = lib.mkEnableOption "Twingate Client daemon";
+    enable = lib.mkEnableOption (lib.mdDoc "Twingate Client daemon");
     package = lib.mkPackageOption pkgs "twingate" { };
   };
 
diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
index 9537ab4c1784..c96395182837 100644
--- a/pkgs/applications/networking/twingate/default.nix
+++ b/pkgs/applications/networking/twingate/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2024.98.119300";
+  version = "2024.137.123424";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-N0cabYHaF5H1EeriQRQL7bN5UM85oOGrm9pxGr1AlEk=";
+    hash = "sha256-sCeeEEXjNnk+nYX5QFZh6hkxGnS3NJ+eAVgSvvpQBwg=";
   };
 
   buildInputs = [
