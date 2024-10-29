From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ludusavi: 0.25.0 -> 0.26.0
Date: Tue, 29 Oct 2024 20:36:03 +0000
Message-ID: <352185.patch.aa28a21c3851@nixpkgs.nixlore.dev>
In-Reply-To: <352185@nixpkgs.nixlore.dev>
References: <352185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352185/commits/aa28a21c38517912fa87ee2cccfa41cc1f605773
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/ludusavi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/backup/ludusavi/default.nix b/pkgs/applications/backup/ludusavi/default.nix
index 62a6ac58b7b4..1f5711136f92 100644
--- a/pkgs/applications/backup/ludusavi/default.nix
+++ b/pkgs/applications/backup/ludusavi/default.nix
@@ -23,16 +23,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ludusavi";
-  version = "0.25.0";
+  version = "0.26.0";
 
   src = fetchFromGitHub {
     owner = "mtkennerly";
     repo = "ludusavi";
     rev = "v${version}";
-    hash = "sha256-GjecssOc5xVni73uNRQ/GaZmIdM9r09I8GpPK+jwoAY=";
+    hash = "sha256-nmgzQgTwxdFLbZvpMtMNkxeu0/XmHb/BOYqaivRDQvM=";
   };
 
-  cargoHash = "sha256-9QaQjb7bdDl4NWKbV+dfu9BgFU8NO3CZEvKSXujMUtI=";
+  cargoHash = "sha256-bRtAV+sWBtW7viIMeBhW/TS0vGPa3CyaUfYMIH+RdfY=";
 
   nativeBuildInputs = [
     cmake
