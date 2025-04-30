From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nct6687d: 0-unstable-2024-11-05 -> 0-unstable-2025-04-27
Date: Wed, 30 Apr 2025 18:44:14 +0000
Message-ID: <403124.patch.b5f348ddc7f1@nixpkgs.nixlore.dev>
In-Reply-To: <403124@nixpkgs.nixlore.dev>
References: <403124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403124/commits/b5f348ddc7f14cdfa2e0f043f206313e15299bb9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nct6687d/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index af29f4888321..74287f16a65c 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "nct6687d";
-  version = "0-unstable-2024-11-05";
+  version = "0-unstable-2025-04-27";
 
   src = fetchFromGitHub {
     owner = "Fred78290";
     repo = "nct6687d";
-    rev = "2f1a27a29f71797922c74afda6a39ce368e80356";
-    hash = "sha256-fnSy3C6R8SHlu+xB+1ID8m4Eqfgb2+2y3DkDlp3blVo=";
+    rev = "19f66d618fc2c73b277ca1a8c72a336cf2072cbe";
+    hash = "sha256-Wmze2kU5kGZ/afeW5ZG6d4n2//l/EpLanbaY4Nn/K3c=";
   };
 
   setSourceRoot = ''
