From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astromenace: 1.4.2 -> 1.4.3
Date: Thu, 20 Feb 2025 14:41:16 +0000
Message-ID: <383667.patch.073db2742637@nixpkgs.nixlore.dev>
In-Reply-To: <383667@nixpkgs.nixlore.dev>
References: <383667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383667/commits/073db274263746b7330c825afd98649e13cba419
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/viewizard/astromenace/releases/tag/v1.4.3
(cherry picked from commit e24bb30bdd537e414f0cb74cdee23c1bc749d3d6)
---
 pkgs/by-name/as/astromenace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/astromenace/package.nix b/pkgs/by-name/as/astromenace/package.nix
index fcfb91b8eae5..d59a9d6f0c9e 100644
--- a/pkgs/by-name/as/astromenace/package.nix
+++ b/pkgs/by-name/as/astromenace/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation rec {
   pname = "astromenace";
-  version = "1.4.2";
+  version = "1.4.3";
 
   src = fetchFromGitHub {
     owner = "viewizard";
     repo = "astromenace";
     rev = "v${version}";
-    hash = "sha256-VFFFYHsBxkURHqOBeuRuIxRKsy8baw2izOZ/qXUkiW8=";
+    hash = "sha256-W6d+8iw7/r2qJbE75U7egxqvK2HXaKzk+GtnspZRAxk=";
   };
 
   patches = [
