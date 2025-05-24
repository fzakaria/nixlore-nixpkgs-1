From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2025-04-27 -> 0-unstable-2025-05-17
Date: Sat, 24 May 2025 17:16:56 +0000
Message-ID: <410590.patch.944aac15d713@nixpkgs.nixlore.dev>
In-Reply-To: <410590@nixpkgs.nixlore.dev>
References: <410590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410590/commits/944aac15d71314aa47fd120fe18f14e019702ca3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index 74287f16a65c..c51907c9070c 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2025-04-27";
+  version = "0-unstable-2025-05-17";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "19f66d618fc2c73b277ca1a8c72a336cf2072cbe";
-    hash = "sha256-Wmze2kU5kGZ/afeW5ZG6d4n2//l/EpLanbaY4Nn/K3c=";
+    rev = "e2730ffad9449b81ced099bc2827efd2a8c25ddd";
+    hash = "sha256-rqCeKGcke66gDvNSlLlPEqyVKbQrFnonrIT9/GicA7k=";
   };
 
   setSourceRoot = ''
