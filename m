From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qogir-kde: 0-unstable-2024-09-01 -> 0-unstable-2024-09-21
Date: Fri, 27 Sep 2024 23:32:02 +0000
Message-ID: <344970.patch.8dac453957b7@nixpkgs.nixlore.dev>
In-Reply-To: <344970@nixpkgs.nixlore.dev>
References: <344970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344970/commits/8dac453957b77331a01af3b47a8169e2e9119150
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/qogir-kde/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/qogir-kde/default.nix b/pkgs/data/themes/qogir-kde/default.nix
index 224150c17396..0a3d99458663 100644
--- a/pkgs/data/themes/qogir-kde/default.nix
+++ b/pkgs/data/themes/qogir-kde/default.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "qogir-kde";
-  version = "0-unstable-2024-09-01";
+  version = "0-unstable-2024-09-21";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = pname;
-    rev = "dff5c1fbbaa0b824684c65063b635cf27bcb19ce";
-    hash = "sha256-uK9lJVRdMszA0am1/E4mfIN50yNKONH85M7+e0ERtn4=";
+    rev = "9f665cc10ded4fe0a3100c9151a5bd12d1ac50ca";
+    hash = "sha256-3WdDzOKO962RykLS8P4paxEiA1keGhuah/GhAKdsuhA=";
   };
 
   # Propagate sddm theme dependencies to user env otherwise sddm does
