From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] librecad: 2.2.0.2 -> 2.2.1
Date: Sun, 05 Jan 2025 00:42:51 +0000
Message-ID: <371016.patch.908a2adf5735@nixpkgs.nixlore.dev>
In-Reply-To: <371016@nixpkgs.nixlore.dev>
References: <371016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371016/commits/908a2adf5735c2615c2d2a8c38b451d7404dc10c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/librecad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/librecad/default.nix b/pkgs/applications/misc/librecad/default.nix
index 7d41c040db8e..b65d8a6f7d9a 100644
--- a/pkgs/applications/misc/librecad/default.nix
+++ b/pkgs/applications/misc/librecad/default.nix
@@ -15,13 +15,13 @@
 
 mkDerivation rec {
   pname = "librecad";
-  version = "2.2.0.2";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "LibreCAD";
     repo = "LibreCAD";
     rev = version;
-    sha256 = "sha256-Vj6nvOfmhzou2hhmujm47a7aKBzmgchDb/BbwCb3/hI=";
+    sha256 = "sha256-GBn4lduzaKWEWzeTNjC9TpioSouVj+jVl32PLjc8FBc=";
   };
 
   buildInputs = [
