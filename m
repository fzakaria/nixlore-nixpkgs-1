From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjmap: 0.1.0-unstable-2023-11-13 -> 0.1.0-unstable-2025-03-06
Date: Fri, 07 Mar 2025 22:12:15 +0000
Message-ID: <388062.patch.c4aa871f80a5@nixpkgs.nixlore.dev>
In-Reply-To: <388062@nixpkgs.nixlore.dev>
References: <388062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388062/commits/c4aa871f80a53746a3608e9e1b8f3d1f658015cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjmap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mj/mjmap/package.nix b/pkgs/by-name/mj/mjmap/package.nix
index 8751757fb568..b8925073aad2 100644
--- a/pkgs/by-name/mj/mjmap/package.nix
+++ b/pkgs/by-name/mj/mjmap/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "mjmap";
-  version = "0.1.0-unstable-2023-11-13";
+  version = "0.1.0-unstable-2025-03-06";
 
   src = fetchFromSourcehut {
     owner = "~rockorager";
     repo = "mjmap";
-    rev = "d54badae8152b4db6eec8b03a7bd7c5ff1724aa7";
-    hash = "sha256-yFYYnklNNOHTfoT54kOIVoM4t282/0Ir4l72GmqlGSY=";
+    rev = "fdc1658f1a3d57594479535692ed06c6e19cc859";
+    hash = "sha256-178S4Y4h31z0OCedS44udxyv8TfgZoDykApg3pX15oQ=";
   };
 
   vendorHash = "sha256-fJuPrzjRH0FpYj2D9CsFdsdzYT0C3/D2PhmJIZTsgfQ=";
