From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emacsPackages.lspce-module: 1.1.0-unstable-2024-07-14 -> 1.1.0-unstable-2024-08-04
Date: Tue, 06 Aug 2024 03:08:44 +0000
Message-ID: <332629.patch.22395f0ca579@nixpkgs.nixlore.dev>
In-Reply-To: <332629@nixpkgs.nixlore.dev>
References: <332629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332629/commits/22395f0ca579d00b1ce79b7cb2807d82affe9a3b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/lspce-module/package.nix              | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix
index 6207fbe947f9..472b53db0247 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce-module/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "lspce-module";
-  version = "1.1.0-unstable-2024-07-14";
+  version = "1.1.0-unstable-2024-08-04";
 
   src = fetchFromGitHub {
     owner = "zbelial";
     repo = "lspce";
-    rev = "fd320476df89cfd5d10f1b70303c891d3b1e3c81";
-    hash = "sha256-KnERYq/CvJhJIdQkpH/m82t9KFMapPl+CyZkYyujslU=";
+    rev = "59b9c0551ee34440d3cc754313ac8076f7076f54";
+    hash = "sha256-VpIsAteBEoENhejS0QqAZRoEYgaDpVCdPqrgrj4OcIU=";
   };
 
-  cargoHash = "sha256-I2OobRu1hc6xc4bRrIO1FImPYBbFy1jXPcTsivbbskk=";
+  cargoHash = "sha256-q0xUOzDRpiAdvtH3rzCOZRYthGR6MvbiXB4a7cDgf9A=";
 
   checkFlags = [
     # flaky test
