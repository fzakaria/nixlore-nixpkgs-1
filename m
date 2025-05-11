From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rtl8192eu: 2024-05-07 -> 2025-05-04
Date: Sun, 11 May 2025 16:53:11 +0000
Message-ID: <406219.patch.14abbda063f7@nixpkgs.nixlore.dev>
In-Reply-To: <406219@nixpkgs.nixlore.dev>
References: <406219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406219/commits/14abbda063f7823540ef0932d67ad7eb9e5c94c1
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/Mange/rtl8192eu-linux-driver/compare/27410641da6926eb1ac565068ff89d35f7496328...27aa922c298f2be240eec6c2e8636fe865ece195
---
 pkgs/os-specific/linux/rtl8192eu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8192eu/default.nix b/pkgs/os-specific/linux/rtl8192eu/default.nix
index cb6c7fe94cf9..dca9dd5c7c11 100644
--- a/pkgs/os-specific/linux/rtl8192eu/default.nix
+++ b/pkgs/os-specific/linux/rtl8192eu/default.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "rtl8192eu";
-  version = "${kernel.version}-4.4.1.20240507";
+  version = "${kernel.version}-4.4.1.20250504";
 
   src = fetchFromGitHub {
     owner = "Mange";
     repo = "rtl8192eu-linux-driver";
-    rev = "27410641da6926eb1ac565068ff89d35f7496328";
-    sha256 = "sha256-/BztTE3yKw35Oo7KkzHMtD+8qpJNXWiSwR3YjrotR0I=";
+    rev = "27aa922c298f2be240eec6c2e8636fe865ece195";
+    sha256 = "sha256-1Kz/GgsHsEgrp+1x2rLpJpo98Ur16aWf9CV0gcYmp0Q=";
   };
 
   hardeningDisable = [ "pic" ];
