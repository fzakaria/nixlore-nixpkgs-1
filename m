From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breitbandmessung: 3.8.0 -> 3.9.0
Date: Mon, 23 Jun 2025 09:11:57 +0000
Message-ID: <419201.patch.4822bccad525@nixpkgs.nixlore.dev>
In-Reply-To: <419201@nixpkgs.nixlore.dev>
References: <419201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419201/commits/4822bccad5259bab0fdba5051f73ba53d9c03cb8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/breitbandmessung/sources.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/breitbandmessung/sources.nix b/pkgs/applications/networking/breitbandmessung/sources.nix
index c93d42c237ae..c51230b75f07 100644
--- a/pkgs/applications/networking/breitbandmessung/sources.nix
+++ b/pkgs/applications/networking/breitbandmessung/sources.nix
@@ -1,11 +1,11 @@
 {
-  version = "3.8.0";
+  version = "3.9.0";
   x86_64-linux = {
-    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.8.0-linux.deb";
-    sha256 = "sha256-0smSLq8PAwEWK9yf4GeUjXcKlKVRoqfb+qd8w3ppQqA=";
+    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.9.0-linux.deb";
+    sha256 = "sha256-OG+oZr5UHIjrQOxPmLs/DzGJuUAd5pAyvLuTOvhC+20=";
   };
   x86_64-darwin = {
-    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.8.0-mac.dmg";
-    sha256 = "sha256-lysO25oDNDs86Es2VO3XSafVpZU5mcKAZXEdkn0AHig=";
+    url = "https://download.breitbandmessung.de/bbm/Breitbandmessung-3.9.0-mac.dmg";
+    sha256 = "sha256-Tvb2Cum/Bavu+VAVS/1O7pxSIVLdP2XzTG27fhgIh9E=";
   };
 }
