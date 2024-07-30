From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qogir-kde: 0-unstable-2024-06-28 -> 0-unstable-2024-07-29
Date: Tue, 30 Jul 2024 10:38:34 +0000
Message-ID: <331057.patch.739ceab3d093@nixpkgs.nixlore.dev>
In-Reply-To: <331057@nixpkgs.nixlore.dev>
References: <331057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331057/commits/739ceab3d09382af733ef8fdf3f63ce441467ae4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/qogir-kde/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/qogir-kde/default.nix b/pkgs/data/themes/qogir-kde/default.nix
index 635548c8872f..8e60dd909468 100644
--- a/pkgs/data/themes/qogir-kde/default.nix
+++ b/pkgs/data/themes/qogir-kde/default.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "qogir-kde";
-  version = "0-unstable-2024-06-28";
+  version = "0-unstable-2024-07-29";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = pname;
-    rev = "5224dbdeed76c5ed4b7b5ff6d0b48ebe82547228";
-    hash = "sha256-qS0bVfweSXv2Sox3cXQ8PfcPD+WA6kwrEoS0ijxWZE8=";
+    rev = "5a19a4b4006b7486af12a5f051ca5377104cab1b";
+    hash = "sha256-DHV2iVEYxGY9+21TF9YLEH0OoDWVTvcCJytb7k+nS8M=";
   };
 
   # Propagate sddm theme dependencies to user env otherwise sddm does
