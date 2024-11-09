From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sof-firmware: 2024.09 -> 2024.09.1
Date: Sat, 09 Nov 2024 03:31:43 +0000
Message-ID: <354675.patch.52d9819163a6@nixpkgs.nixlore.dev>
In-Reply-To: <354675@nixpkgs.nixlore.dev>
References: <354675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354675/commits/52d9819163a6e2387915fca0469e2468ccf07ed0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/sof-firmware/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/sof-firmware/default.nix b/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
index 35978f1b6692..bff0d13b68b1 100644
--- a/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
+++ b/pkgs/os-specific/linux/firmware/sof-firmware/default.nix
@@ -5,11 +5,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "sof-firmware";
-  version = "2024.09";
+  version = "2024.09.1";
 
   src = fetchurl {
     url = "https://github.com/thesofproject/sof-bin/releases/download/v${version}/sof-bin-${version}.tar.gz";
-    sha256 = "sha256-6kfZn4E1kAjQdhi8oQPPePgthOlAv+lBoor+B8jLxiA=";
+    sha256 = "sha256-qblNlmSKsTnYJwxyhSLQrXRwJ2vGow7683UmUNIehOY=";
   };
 
   dontFixup = true; # binaries must not be stripped or patchelfed
