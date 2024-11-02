From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/10]_orca:_47.0_=E2=86=92_47.1?=
Date: Sat, 02 Nov 2024 15:46:12 +0000
Message-ID: <353154.patch.17618f4547ac@nixpkgs.nixlore.dev>
In-Reply-To: <353154@nixpkgs.nixlore.dev>
References: <353154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353154/commits/17618f4547ac26d8c668f6e309702669082b8f71
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/orca/-/compare/ORCA_47_0...ORCA_47_1
---
 pkgs/by-name/or/orca/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 797f0c546449..4acbd6492b25 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -28,13 +28,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "orca";
-  version = "47.0";
+  version = "47.1";
 
   format = "other";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    hash = "sha256-/B8wRN/iqfQgoCZJPoAOTGNMrIFM/UfuF/vP+GqyT/Q=";
+    hash = "sha256-0H16zehWVUaXOp8pcwcy8xcmq2vJ3Mzq0uEgTX2ARO0=";
   };
 
   patches = [
