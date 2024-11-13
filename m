From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] archipelago-minecraft: Update to jdk 21
Date: Wed, 13 Nov 2024 01:00:02 +0000
Message-ID: <355563.patch.dce6d7412e5e@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563/commits/dce6d7412e5e4a038b0b6892c521d36610fd7a95
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this randomizer now uses Minecraft 1.20.4, this is the best JDK
version available.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index beb25b36d18a..1d5c503e2dda 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -219,7 +219,7 @@ with pkgs;
 
   aocd = with python3Packages; toPythonApplication aocd;
 
-  archipelago-minecraft = callPackage ../by-name/ar/archipelago/package.nix { extraPackages = [jdk17]; };
+  archipelago-minecraft = callPackage ../by-name/ar/archipelago/package.nix { extraPackages = [jdk21]; };
 
   asitop = pkgs.python3Packages.callPackage ../os-specific/darwin/asitop { };
 
