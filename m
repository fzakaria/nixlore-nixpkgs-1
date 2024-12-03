From: "scraptux" <git@thomasjasny.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] grpc: 1.67.0 -> 1.68.1
Date: Tue, 03 Dec 2024 07:38:11 +0000
Message-ID: <361357.patch.3d284e087cc1@nixpkgs.nixlore.dev>
In-Reply-To: <361357@nixpkgs.nixlore.dev>
References: <361357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361357/commits/3d284e087cc10a22bb80e558e6551c9a3f420288
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/grpc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
index ee467e8ad18a..74fe412380b2 100644
--- a/pkgs/development/libraries/grpc/default.nix
+++ b/pkgs/development/libraries/grpc/default.nix
@@ -24,7 +24,7 @@
 # nixpkgs-update: no auto update
 stdenv.mkDerivation rec {
   pname = "grpc";
-  version = "1.67.0"; # N.B: if you change this, please update:
+  version = "1.68.1"; # N.B: if you change this, please update:
     # pythonPackages.grpcio
     # pythonPackages.grpcio-channelz
     # pythonPackages.grpcio-health-checking
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     owner = "grpc";
     repo = "grpc";
     rev = "v${version}";
-    hash = "sha256-NjoSm3ZiHqe0QeVRFWO2FheoOzKjSX2oyiCM3qNUxhM=";
+    hash = "sha256-Rp+vg90biF6XXa4rVaLPWMjmWYut9XmBPgxQDTnltzk=";
     fetchSubmodules = true;
   };
 
