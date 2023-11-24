From: "Lillian Violet" <5870597+Lillian-Violet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Update Azure data studio
Date: Fri, 24 Nov 2023 13:14:43 +0000
Message-ID: <269635.patch.3e5040299cc3@nixpkgs.nixlore.dev>
In-Reply-To: <269635@nixpkgs.nixlore.dev>
References: <269635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269635/commits/3e5040299cc316fc959e724bdfac796666e83877
X-GitHub-Login: Lillian-Violet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/azuredatastudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
index f90bed6390f2..0a8d24325bdf 100644
--- a/pkgs/applications/misc/azuredatastudio/default.nix
+++ b/pkgs/applications/misc/azuredatastudio/default.nix
@@ -72,14 +72,14 @@ in
 stdenv.mkDerivation rec {
 
   pname = "azuredatastudio";
-  version = "1.44.1";
+  version = "1.47.0";
 
   desktopItems = [ desktopItem urlHandlerDesktopItem ];
 
   src = fetchurl {
     name = "${pname}-${version}.tar.gz";
     url = "https://azuredatastudio-update.azurewebsites.net/${version}/linux-x64/stable";
-    sha256 = "sha256-6kEV331kt+/7/uWKZmTTkJX4P06CfxC8Ogq052qlUEg=";
+    sha256 = "sha256-0000000000000000000000000000000000000000000=";
   };
 
   nativeBuildInputs = [
