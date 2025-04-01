From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-create-agent: 1.6.1 -> 1.7.0
Date: Tue, 01 Apr 2025 14:45:58 +0000
Message-ID: <395199.patch.5ad8c5cc3849@nixpkgs.nixlore.dev>
In-Reply-To: <395199@nixpkgs.nixlore.dev>
References: <395199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395199/commits/5ad8c5cc384918fbc99846ff84bde06ebbbb25a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-create-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ar/arduino-create-agent/package.nix b/pkgs/by-name/ar/arduino-create-agent/package.nix
index 1f3a0995cad8..093eee137e65 100644
--- a/pkgs/by-name/ar/arduino-create-agent/package.nix
+++ b/pkgs/by-name/ar/arduino-create-agent/package.nix
@@ -8,20 +8,20 @@
 
 buildGoModule rec {
   pname = "arduino-create-agent";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "arduino";
     repo = "arduino-create-agent";
     rev = "${version}";
-    hash = "sha256-TWyjF/2F3ub+sGFOTWc3kv2w6SRrvDaBSztOki32oxc=";
+    hash = "sha256-L77LDMe6KTwQ2qAx3OT1O27h4DhAjZzcs8WL/N7E8hI=";
   };
 
   patches = [
     ./updater.patch
   ];
 
-  vendorHash = "sha256-SV0Cw0MrAufBleloG1m4qNPme03cBj0UgQGL7jY1wY4=";
+  vendorHash = "sha256-Nrw7l3nV1sMVWs1HECQJYohKiD0gPvWQOLD7eohEd1A=";
 
   ldflags = [
     "-X github.com/arduino/arduino-create-agent/version.versionString=${version}"
