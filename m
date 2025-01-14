From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [backport release-24.11] gerrit: 3.10.3 -> 3.10.4
Date: Tue, 14 Jan 2025 05:38:46 +0000
Message-ID: <373642.patch.b2612e4f20f1@nixpkgs.nixlore.dev>
In-Reply-To: <373642@nixpkgs.nixlore.dev>
References: <373642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373642/commits/b2612e4f20f13b21692d3398ae2ce90a68767c99
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gerrit/package.nix b/pkgs/by-name/ge/gerrit/package.nix
index 0db54bbf88ec..a30faeaa842e 100644
--- a/pkgs/by-name/ge/gerrit/package.nix
+++ b/pkgs/by-name/ge/gerrit/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gerrit";
-  version = "3.10.3";
+  version = "3.10.4";
 
   src = fetchurl {
     url = "https://gerrit-releases.storage.googleapis.com/gerrit-${version}.war";
-    hash = "sha256-pVI5YZihvJNuaboh2dLe/Aw371rNPiGbaLUd0ALpANQ=";
+    hash = "sha256-uHeBKOFVid6ik2DGtj23dnVmz1Ch4GVRgbZVJa8thn0=";
   };
 
   buildCommand = ''
