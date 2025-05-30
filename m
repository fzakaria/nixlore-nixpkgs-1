From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.ppsspp: 0-unstable-2025-05-19 -> 0-unstable-2025-05-29
Date: Fri, 30 May 2025 08:56:01 +0000
Message-ID: <412284.patch.f33cb9d60c6c@nixpkgs.nixlore.dev>
In-Reply-To: <412284@nixpkgs.nixlore.dev>
References: <412284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412284/commits/f33cb9d60c6cc282bf25b5cc2b2170d1ec073676
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/ppsspp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/ppsspp.nix b/pkgs/applications/emulators/libretro/cores/ppsspp.nix
index 37875157ab64..83143f3ccdd9 100644
--- a/pkgs/applications/emulators/libretro/cores/ppsspp.nix
+++ b/pkgs/applications/emulators/libretro/cores/ppsspp.nix
@@ -13,13 +13,13 @@
 }:
 mkLibretroCore {
   core = "ppsspp";
-  version = "0-unstable-2025-05-19";
+  version = "0-unstable-2025-05-29";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
-    rev = "48852ed81dbfb4b502a45eb632d4f999a892cc72";
-    hash = "sha256-XgYu36byAxXTDsgq4Iz+VPWQNsPxXQP+hx+/MYZkm6k=";
+    rev = "9bebc1233017c7869f8a3e1025026803d968ef81";
+    hash = "sha256-Un97Xa7Nt+v7T356Gdk0EZTOPMmlkv6Xl/2dilGhsxw=";
     fetchSubmodules = true;
   };
 
