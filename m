From: "Lunitur" <karlo.puselj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mfcl3730cdncupswrapper: init at 1.0.2-0
Date: Fri, 11 Apr 2025 18:13:52 +0000
Message-ID: <397977.patch.d318f0074d20@nixpkgs.nixlore.dev>
In-Reply-To: <397977@nixpkgs.nixlore.dev>
References: <397977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397977/commits/d318f0074d20303c6b4fcfb8454c80d3eab1dc3a
X-GitHub-Login: Lunitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20554fad899c..cc7628aad020 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19129,6 +19129,7 @@ with pkgs;
   mfcl3770cdwcupswrapper = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw { }).cupswrapper;
 
   mfcl3730cdnlpr = (callPackage ../misc/cups/drivers/brother/mfcl3730cdn { }).driver;
+  mfcl3730cdncupswrapper = (callPackage ../misc/cups/drivers/brother/mfcl3730cdn { }).cupswrapper;
 
   samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
   samsung-unified-linux-driver_4_01_17 = callPackage ../misc/cups/drivers/samsung/4.01.17.nix { };
