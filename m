From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartmontools: update drivedb rev 5388 -> 5661
Date: Thu, 13 Feb 2025 06:44:07 +0000
Message-ID: <381658.patch.977f38b243b8@nixpkgs.nixlore.dev>
In-Reply-To: <381658@nixpkgs.nixlore.dev>
References: <381658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381658/commits/977f38b243b8df54dd97d09bf47a3272dbd5765b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the drive database header to the latest version.

(cherry picked from commit 94878cc319d39919f50d3a64b82f6edf25295cef)
---
 pkgs/tools/system/smartmontools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index b8c594dde470..0ef4f8d72c5c 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -13,11 +13,11 @@
 }:
 
 let
-  dbrev = "5388";
+  dbrev = "5661";
   drivedbBranch = "RELEASE_7_3_DRIVEDB";
   driverdb = fetchurl {
     url = "https://sourceforge.net/p/smartmontools/code/${dbrev}/tree/branches/${drivedbBranch}/smartmontools/drivedb.h?format=raw";
-    sha256 = "sha256-0dtLev4JjeHsS259+qOgg19rz4yjkeX4D3ooUgS4RTI=";
+    sha256 = "sha256-/U3ym9kTG7W+JZxjxORhSV/neJ/hvVEX1hi083UB1K4=";
     name = "smartmontools-drivedb.h";
   };
   scriptPath = lib.makeBinPath (
