From: "RobWalt" <robwalter96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fix: apply review suggestions regarding the package description
Date: Fri, 26 Apr 2024 13:01:17 +0000
Message-ID: <306971.patch.6f7199c52635@nixpkgs.nixlore.dev>
In-Reply-To: <306971@nixpkgs.nixlore.dev>
References: <306971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306971/commits/6f7199c52635f2b3edfab9d66d2c945bdf91dec1
X-GitHub-Login: JasmineLowen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/energyplus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/energyplus/package.nix b/pkgs/by-name/en/energyplus/package.nix
index 98b9b2ecaee6..1038f7579357 100644
--- a/pkgs/by-name/en/energyplus/package.nix
+++ b/pkgs/by-name/en/energyplus/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   dontFixup = true;
 
   meta = with lib; {
-    description = "EnergyPlus™ is a whole building energy simulation program that engineers, architects, and researchers use to model both energy consumption and water use in buildings. ";
+    description = "A whole building energy simulation program to model both energy consumption and water use";
     homepage = "https://github.com/NREL/EnergyPlus";
     license = licenses.energyplus;
     mainProgram = "energyplus";
