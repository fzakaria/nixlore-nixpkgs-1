From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catppuccin-plymouth: 0-unstable-2024-05-28 -> 0-unstable-2024-10-19
Date: Thu, 14 Nov 2024 08:24:29 +0000
Message-ID: <355851.patch.205bb4d14b8f@nixpkgs.nixlore.dev>
In-Reply-To: <355851@nixpkgs.nixlore.dev>
References: <355851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355851/commits/205bb4d14b8f22d61383188de28e009f986eadba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-plymouth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-plymouth/package.nix b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
index dcd4602705df..f863353db247 100644
--- a/pkgs/by-name/ca/catppuccin-plymouth/package.nix
+++ b/pkgs/by-name/ca/catppuccin-plymouth/package.nix
@@ -20,13 +20,13 @@ lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
   stdenvNoCC.mkDerivation
   (finalAttrs: {
     inherit pname;
-    version = "0-unstable-2024-05-28";
+    version = "0-unstable-2024-10-19";
 
     src = fetchFromGitHub {
       owner = "catppuccin";
       repo = "plymouth";
-      rev = "e13c348a0f47772303b2da1e9396027d8cda160d";
-      hash = "sha256-6DliqhRncvdPuKzL9LJec3PJWmK/jo9BrrML7g6YcH0=";
+      rev = "e0f58d6fcf3dbc2d35dfc4fec394217fbfa92666";
+      hash = "sha256-He6ER1QNrJCUthFoBBGHBINouW/tozxQy3R79F5tsuo=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/themes/catppuccin-${variant}";
