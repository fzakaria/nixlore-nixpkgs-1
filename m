From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] adpathfinder: 1.2.1 -> 1.2.2
Date: Fri, 11 Dec 2026 15:52:27 +0000
Message-ID: <600860.patch.c3d6e5491da1@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/c3d6e5491da1b9c29255712002baec3a873373bc
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adpathfinder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adpathfinder/package.nix b/pkgs/by-name/ad/adpathfinder/package.nix
index 0053ac795eca..7776d261858d 100644
--- a/pkgs/by-name/ad/adpathfinder/package.nix
+++ b/pkgs/by-name/ad/adpathfinder/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "adpathfinder";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NetSPI";
     repo = "AD-PathFinder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n0lxt3KGgrUXiP/wWLou5HxuLCx+m51gECtqOy43Ssg=";
+    hash = "sha256-Xu7CV3xOXsPn2Lmcu4EUM1j6vu4WL3zQV9a9CwI1vm0=";
   };
 
   build-system = with python3Packages; [ setuptools ];
