From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nzportable-assets: 0-unstable-2024-09-28-13-34-48 -> 0-unstable-2024-12-01-21-00-37
Date: Tue, 19 Nov 2024 08:50:05 +0000
Message-ID: <357199.patch.d1c1045f9a97@nixpkgs.nixlore.dev>
In-Reply-To: <357199@nixpkgs.nixlore.dev>
References: <357199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357199/commits/d1c1045f9a970f98e51a92d29bb472ed6bb8ae86
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzportable-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nz/nzportable-assets/package.nix b/pkgs/by-name/nz/nzportable-assets/package.nix
index c002f5c12151..e3db6a7264ea 100644
--- a/pkgs/by-name/nz/nzportable-assets/package.nix
+++ b/pkgs/by-name/nz/nzportable-assets/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "nzp-assets";
-  version = "0-unstable-2024-09-28-13-34-48";
+  version = "0-unstable-2024-12-01-21-00-37";
 
   src = fetchFromGitHub {
     owner = "nzp-team";
     repo = "assets";
-    rev = "4a7b1b787061c1c7c17ab3b59a8e0e0f44c9546f";
-    hash = "sha256-gCTC/76r0ITIDLIph9uivq0ZJGaPUmlBGizdCUxJrng=";
+    rev = "b5e1f9dad88182c95acd5bf200aa26550746be08";
+    hash = "sha256-762y635sfyHRzEEbs19O2TN1t7t4XJ4BwSJTG2kcpxY=";
   };
 
   outputs = [
