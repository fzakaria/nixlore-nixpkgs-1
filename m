From: "Bintang" <bintangadiputrapratama@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 3.5.3 -> 4.0.0
Date: Fri, 29 Mar 2024 05:04:32 +0000
Message-ID: <299919.patch.8ac8e48e448a@nixpkgs.nixlore.dev>
In-Reply-To: <299919@nixpkgs.nixlore.dev>
References: <299919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299919/commits/8ac8e48e448a5acee6225c970237e20ec6efd919
X-GitHub-Login: spitulax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note: https://github.com/houmain/keymapper/releases/tag/4.0.0
---
 pkgs/tools/inputmethods/keymapper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/keymapper/default.nix b/pkgs/tools/inputmethods/keymapper/default.nix
index 5cedfce20198..3e18ac264e4d 100644
--- a/pkgs/tools/inputmethods/keymapper/default.nix
+++ b/pkgs/tools/inputmethods/keymapper/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "3.5.3";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     rev = finalAttrs.version;
-    hash = "sha256-CfZdLeWgeNwy9tEJ3UDRplV0sRcKE4J6d3CxC9gqdmE=";
+    hash = "sha256-uMK8si0ATrpIesoWv7VavJQECFbB8qsck28VtkH3FY0=";
   };
 
   # all the following must be in nativeBuildInputs
