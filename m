From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picom-pijulius: 8.2-unstable-2024-11-12 -> 8.2-unstable-2024-11-15
Date: Mon, 25 Nov 2024 06:19:56 +0000
Message-ID: <358893.patch.a77a60f882cc@nixpkgs.nixlore.dev>
In-Reply-To: <358893@nixpkgs.nixlore.dev>
References: <358893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358893/commits/a77a60f882cc2b9dbbe280480da95094cd2c4ddb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-pijulius/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
index 442e32fda0dc..579cc079c821 100644
--- a/pkgs/by-name/pi/picom-pijulius/package.nix
+++ b/pkgs/by-name/pi/picom-pijulius/package.nix
@@ -8,13 +8,13 @@
 
 picom.overrideAttrs (previousAttrs: {
   pname = "picom-pijulius";
-  version = "8.2-unstable-2024-11-12";
+  version = "8.2-unstable-2024-11-15";
 
   src = fetchFromGitHub {
     owner = "pijulius";
     repo = "picom";
-    rev = "136ee8d0704753b535d59a4aea03d494929ce081";
-    hash = "sha256-om4vHKXA1FFy6b6DrmVunfOMco3SZxiNoIYyXK+j7k8=";
+    rev = "4a55916e1f10d459a1f89ebb858b6b86b9fb284c";
+    hash = "sha256-TY7EbVEiTzjNjAj5mOIDXp3sQcIO3shG3vVFIonBPqc=";
   };
 
   dontVersionCheck = true;
