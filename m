From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vkd3d-proton: 2.8-unstable-2023-04-21 -> 2.12
Date: Fri, 14 Jun 2024 18:42:50 +0000
Message-ID: <319877.patch.cad0990ad2bc@nixpkgs.nixlore.dev>
In-Reply-To: <319877@nixpkgs.nixlore.dev>
References: <319877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319877/commits/cad0990ad2bc3e6854f63ef5d862311beed1e5d5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkd3d-proton/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vk/vkd3d-proton/sources.nix b/pkgs/by-name/vk/vkd3d-proton/sources.nix
index 91a56dcb1335..de7eeaaeaf4f 100644
--- a/pkgs/by-name/vk/vkd3d-proton/sources.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/sources.nix
@@ -6,12 +6,12 @@
   vkd3d-proton = let
     self = {
       pname = "vkd3d-proton";
-      version = "2.8-unstable-2023-04-21";
+      version = "2.12";
 
       src = fetchFromGitHub {
         owner = "HansKristian-Work";
         repo = "vkd3d-proton";
-        rev = "83308675078e9ea263fa8c37af95afdd15b3ab71";
+        rev = "v${self.version}";
         fetchSubmodules = true;
         #
         # Some files are filled by using Git commands; it requires deepClone.
@@ -32,7 +32,7 @@
           git describe --always --tags --dirty=+ > .nixpkgs-auxfiles/vkd3d_version
           find $out -name .git -print0 | xargs -0 rm -fr
         '';
-        hash = "sha256-KAa7iidME3iVGLvGmCysU3Vnl14Et8Es/5n6m6E+jHU=";
+        hash = "sha256-ev7wVxTapjhPBSNyJzbZXAnZUluCB2lMLkPH581zy9I=";
       };
     };
   in
