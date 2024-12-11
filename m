From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2024-11-15 -> 8.2-unstable-2024-12-05
Date: Wed, 11 Dec 2024 21:52:01 +0000
Message-ID: <364375.patch.03783f3760a9@nixpkgs.nixlore.dev>
In-Reply-To: <364375@nixpkgs.nixlore.dev>
References: <364375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364375/commits/03783f3760a97d5643dcc1d581fc7d64779bfbaf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index 579cc079c821..ed81f6b28dda 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -8,13 +8,13 @@
 
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2024-11-15";
+  version = "8.2-unstable-2024-12-05";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "4a55916e1f10d459a1f89ebb858b6b86b9fb284c";
-    hash = "sha256-TY7EbVEiTzjNjAj5mOIDXp3sQcIO3shG3vVFIonBPqc=";
+    rev = "9b7d7bdaee0c697f416e3d6b41f1453aeaa07c78";
+    hash = "sha256-9HCtbRwDrjB/i89O5igPdyxHo8AKiznltrjTdBjenlk=";
   };
 
   dontVersionCheck = true;
