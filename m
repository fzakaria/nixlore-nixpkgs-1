From: "Kamillaova" <me@kamillaova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raycast: 1.81.0 -> 1.81.2
Date: Tue, 20 Aug 2024 14:48:39 +0000
Message-ID: <336079.patch.1e361a53fe36@nixpkgs.nixlore.dev>
In-Reply-To: <336079@nixpkgs.nixlore.dev>
References: <336079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336079/commits/1e361a53fe3635760c674ebe3d87e99d427617ee
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/raycast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/raycast/default.nix b/pkgs/os-specific/darwin/raycast/default.nix
index 1e737623407e..1b866a70691b 100644
--- a/pkgs/os-specific/darwin/raycast/default.nix
+++ b/pkgs/os-specific/darwin/raycast/default.nix
@@ -11,12 +11,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "raycast";
-  version = "1.81.0";
+  version = "1.81.2";
 
   src = fetchurl {
     name = "Raycast.dmg";
     url = "https://releases.raycast.com/releases/${finalAttrs.version}/download?build=universal";
-    hash = "sha256-tyBlis+KfayGINWoxtISkG2A40lpYhAQbsEmLL0LmzI=";
+    hash = "sha256-Yz4H71doc5QC+AX5iSmOwewuKjU9dnK5ijVzYoOedYc=";
   };
 
   dontPatch = true;
