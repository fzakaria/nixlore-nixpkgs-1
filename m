From: "Hentioe" <meow.i5.br@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termius: 8.1.2 -> 8.12.5
Date: Thu, 30 May 2024 16:34:33 +0000
Message-ID: <315946.patch.d7864cb6ef7d@nixpkgs.nixlore.dev>
In-Reply-To: <315946@nixpkgs.nixlore.dev>
References: <315946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315946/commits/d7864cb6ef7d98c86ead60b206ea6395b1319323
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/termius/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
index 0f16865ac8e3..a6056ec1212f 100644
--- a/pkgs/applications/networking/termius/default.nix
+++ b/pkgs/applications/networking/termius/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "termius";
-  version = "8.1.2";
+  version = "8.12.5";
 
   src = fetchurl {
     # find the latest version with
@@ -23,8 +23,8 @@ stdenv.mkDerivation rec {
     # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-app | jq '.download_url' -r
     # and the sha512 with
     # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-app | jq '.download_sha512' -r
-    url = "https://api.snapcraft.io/api/v1/snaps/download/WkTBXwoX81rBe3s3OTt3EiiLKBx2QhuS_167.snap";
-    hash = "sha512-M/cyLfSnoCFJcdGXlA5/kH/MuyRpYcfBoyp6y6KSsTyh8Goq6niGZAQcCdIjNX8KVUvmcTWISsx8so4W5BrkCw==";
+    url = "https://api.snapcraft.io/api/v1/snaps/download/WkTBXwoX81rBe3s3OTt3EiiLKBx2QhuS_191.snap";
+    hash = "sha512-k4OuMOvDT0cpcP+Ax4rObutvT6A0AnKmRC3QosSOKeLt8AUt37jO83WnMs/KJMa/dZiVBgrYr0kdw+svA9yYdw==";
   };
 
   desktopItem = makeDesktopItem {
