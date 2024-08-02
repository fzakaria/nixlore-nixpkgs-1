From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] vkd3d-proton: 2.8-unstable-2023-04-21 -> 2.9
Date: Fri, 02 Aug 2024 14:36:11 +0000
Message-ID: <331789.patch.71b09ba73770@nixpkgs.nixlore.dev>
In-Reply-To: <331789@nixpkgs.nixlore.dev>
References: <331789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331789/commits/71b09ba73770d42a54568567e0e100325174dee2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkd3d-proton/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vk/vkd3d-proton/sources.nix b/pkgs/by-name/vk/vkd3d-proton/sources.nix
index f595273e2e33..0085d7af8453 100644
--- a/pkgs/by-name/vk/vkd3d-proton/sources.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/sources.nix
@@ -5,12 +5,12 @@
     let
       self = {
         pname = "vkd3d-proton";
-        version = "2.8-unstable-2023-04-21";
+        version = "2.9";
 
         src = fetchFromGitHub {
           owner = "HansKristian-Work";
           repo = "vkd3d-proton";
-          rev = "83308675078e9ea263fa8c37af95afdd15b3ab71";
+          rev = "v${self.version}";
           fetchSubmodules = true;
           #
           # Some files are filled by using Git commands; it requires deepClone.
@@ -31,7 +31,7 @@
             git describe --always --tags --dirty=+ > .nixpkgs-auxfiles/vkd3d_version
             find $out -name .git -print0 | xargs -0 rm -fr
           '';
-          hash = "sha256-KAa7iidME3iVGLvGmCysU3Vnl14Et8Es/5n6m6E+jHU=";
+          hash = "sha256-Ok81JdDdkaqr5WEku5V+Dc3/6uEXTj9TSd0eoz+0cpw=";
         };
       };
     in
