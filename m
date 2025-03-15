From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.rtl8821ce: 0-unstable-2025-02-08 -> 0-unstable-2025-03-12
Date: Sat, 15 Mar 2025 06:23:14 +0000
Message-ID: <390028.patch.c878254a5909@nixpkgs.nixlore.dev>
In-Reply-To: <390028@nixpkgs.nixlore.dev>
References: <390028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390028/commits/c878254a5909648c8519af1e834acffb7a502015
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf5ace02200790ddca65ee0f67ace63321cc0dbd)
---
 pkgs/os-specific/linux/rtl8821ce/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8821ce/default.nix b/pkgs/os-specific/linux/rtl8821ce/default.nix
index 32186e1b6fe0..4fcd4154a28d 100644
--- a/pkgs/os-specific/linux/rtl8821ce/default.nix
+++ b/pkgs/os-specific/linux/rtl8821ce/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rtl8821ce";
-  version = "0-unstable-2025-02-08";
+  version = "0-unstable-2025-03-12";
 
   src = fetchFromGitHub {
     owner = "tomaspinho";
     repo = "rtl8821ce";
-    rev = "46d1a59e37364ed4aedcb09746f0ae412e6b2066";
-    hash = "sha256-vQM7e8tuy4Lf2HvGtHUvOxulF4DIhX33vFel9u9i178=";
+    rev = "1bbfc35ece57cbdfb8473c49d3c6464eede54191";
+    hash = "sha256-n9g98qORHdFVTU6jlMnCFvqW/xz6SDKqIBjT+IFEiHU=";
   };
 
   hardeningDisable = [ "pic" ];
