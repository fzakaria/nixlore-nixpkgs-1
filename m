From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plymouth-vortex-ubuntu-theme: 0-unstable-2024-05-05 -> 0-unstable-2024-11-20
Date: Tue, 10 Dec 2024 15:20:06 +0000
Message-ID: <363951.patch.7e54045794e3@nixpkgs.nixlore.dev>
In-Reply-To: <363951@nixpkgs.nixlore.dev>
References: <363951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363951/commits/7e54045794e3d3e891b6603df242e4fe8d957d7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plymouth-vortex-ubuntu-theme/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plymouth-vortex-ubuntu-theme/package.nix b/pkgs/by-name/pl/plymouth-vortex-ubuntu-theme/package.nix
index d6223df07cda..e1faaa81ea42 100644
--- a/pkgs/by-name/pl/plymouth-vortex-ubuntu-theme/package.nix
+++ b/pkgs/by-name/pl/plymouth-vortex-ubuntu-theme/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "plymouth-vortex-ubuntu-theme";
-  version = "0-unstable-2024-05-05";
+  version = "0-unstable-2024-11-20";
 
   src = fetchFromGitHub {
     owner = "emanuele-scarsella";
     repo = "vortex-ubuntu-plymouth-theme";
-    rev = "331a201918a3b026dd200659403c1cf779c718f0";
-    hash = "sha256-RSWfuKCdsuFA2e5kb0OXnxW+QV7b2iHVvZEKVHoLgMw=";
+    rev = "5b3c88102fd8f322626c01514deedd7ba8e7ebdd";
+    hash = "sha256-AuYLjyOfpmwE4pFhKDQdR1uC+6Rr5FWUC5h9yWesXRE=";
   };
 
   dontBuild = true;
