From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.rtl8821ce: 0-unstable-2025-02-08 -> 0-unstable-2025-03-12
Date: Wed, 12 Mar 2025 09:27:21 +0000
Message-ID: <389175.patch.9ad0d2daae16@nixpkgs.nixlore.dev>
In-Reply-To: <389175@nixpkgs.nixlore.dev>
References: <389175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389175/commits/9ad0d2daae16b5cdea67af7394d6234f26c26db9
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
