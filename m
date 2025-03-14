From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kdevelop-pg-qt: 2.3.0 -> 2.4.0
Date: Fri, 14 Mar 2025 00:53:28 +0000
Message-ID: <389700.patch.44a1352d5d8e@nixpkgs.nixlore.dev>
In-Reply-To: <389700@nixpkgs.nixlore.dev>
References: <389700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389700/commits/44a1352d5d8efe4c89f56e83074c562a201f023e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kdevelop-pg-qt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/kdevelop-pg-qt/default.nix b/pkgs/kde/misc/kdevelop-pg-qt/default.nix
index 534733516757..408578525ef0 100644
--- a/pkgs/kde/misc/kdevelop-pg-qt/default.nix
+++ b/pkgs/kde/misc/kdevelop-pg-qt/default.nix
@@ -7,14 +7,14 @@
 }:
 mkKdeDerivation rec {
   pname = "kdevelop-pg-qt";
-  version = "2.3.0";
+  version = "2.4.0";
 
   # Breaks with split -dev
   outputs = [ "out" ];
 
   src = fetchurl {
     url = "mirror://kde/stable/kdevelop-pg-qt/${version}/src/kdevelop-pg-qt-${version}.tar.xz";
-    hash = "sha256-PT7zyzlelnDmDDmepthlzHluAOUsNV7tlD++yn2nEg0=";
+    hash = "sha256-rL62HIL116ot3PoY477l4lWRBpcL1tFG1GyV+NAnu4Y=";
   };
 
   extraNativeBuildInputs = [
