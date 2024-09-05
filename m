From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qogir-kde: 0-unstable-2024-07-29 -> 0-unstable-2024-09-01
Date: Thu, 05 Sep 2024 23:08:43 +0000
Message-ID: <339924.patch.81b2b2a85bb6@nixpkgs.nixlore.dev>
In-Reply-To: <339924@nixpkgs.nixlore.dev>
References: <339924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339924/commits/81b2b2a85bb635cc63d3c81d02995d27353d5b1c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/qogir-kde/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/qogir-kde/default.nix b/pkgs/data/themes/qogir-kde/default.nix
index 8e60dd909468..224150c17396 100644
--- a/pkgs/data/themes/qogir-kde/default.nix
+++ b/pkgs/data/themes/qogir-kde/default.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "qogir-kde";
-  version = "0-unstable-2024-07-29";
+  version = "0-unstable-2024-09-01";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = pname;
-    rev = "5a19a4b4006b7486af12a5f051ca5377104cab1b";
-    hash = "sha256-DHV2iVEYxGY9+21TF9YLEH0OoDWVTvcCJytb7k+nS8M=";
+    rev = "dff5c1fbbaa0b824684c65063b635cf27bcb19ce";
+    hash = "sha256-uK9lJVRdMszA0am1/E4mfIN50yNKONH85M7+e0ERtn4=";
   };
 
   # Propagate sddm theme dependencies to user env otherwise sddm does
