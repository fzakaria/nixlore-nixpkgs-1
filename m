From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.13.0-unstable-2025-05-22 -> 0.13.0-unstable-2025-06-18
Date: Fri, 06 Jun 2025 02:25:45 +0000
Message-ID: <414400.patch.7d287601de25@nixpkgs.nixlore.dev>
In-Reply-To: <414400@nixpkgs.nixlore.dev>
References: <414400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414400/commits/7d287601de259ae1f2902b3b3555864c3c365cc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
index 82d51341c9fa..0b89797e6011 100644
--- a/pkgs/servers/klipper/default.nix
+++ b/pkgs/servers/klipper/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.13.0-unstable-2025-05-22";
+  version = "0.13.0-unstable-2025-06-18";
 
   src = fetchFromGitHub {
     owner = "KevinOConnor";
     repo = "klipper";
-    rev = "b1011e3fb14df7470d9b74e59042383012b199c6";
-    sha256 = "sha256-gDOGGTS0UPe0ni+zcRUz9CRhkL6hq1PXCzYC9RpqNU8=";
+    rev = "9346ad1914dc50d12f1e5efe630448bf763d1469";
+    sha256 = "sha256-tcy/9a57Cl2pRx91KmUdlYUW+jDoKe8V3qbs6MIDG6g=";
   };
 
   sourceRoot = "${src.name}/klippy";
