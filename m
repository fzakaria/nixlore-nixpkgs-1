From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] indi-full: update indir-3dparty hash
Date: Mon, 05 Aug 2024 14:49:05 +0000
Message-ID: <332498.patch.31cf7e5b9633@nixpkgs.nixlore.dev>
In-Reply-To: <332498@nixpkgs.nixlore.dev>
References: <332498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332498/commits/31cf7e5b96333df0c3ff1e5569f70493222d0941
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/indilib/indi-full.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
index c24388582d36..ec05f7bf73f6 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-full.nix
@@ -6,7 +6,7 @@ let
     owner = "indilib";
     repo = "indi-3rdparty";
     rev = "v${version}";
-    hash = "sha256-0M+k3A2Lw9EU9V5bX9dGztmdcJzc71XQZv8srmY5NmY=";
+    hash = "sha256-RhtdhMvseQUUFcKDuR1N5qc/86IxmQ/7owpjT+qweqc=";
   };
   indi-firmware = callPackage ./indi-firmware.nix {
     inherit version;
