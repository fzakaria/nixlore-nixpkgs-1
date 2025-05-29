From: "Tawsif Hossain Shafi" <thshafi170@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remove `fakeroot` from `nativeBuildInputs`
Date: Thu, 29 May 2025 09:35:21 +0000
Message-ID: <412027.patch.3950f3b9c374@nixpkgs.nixlore.dev>
In-Reply-To: <412027@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027/commits/3950f3b9c37426132cf2dcbc83f01360f2715b51
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/wa/waydroid-helper/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index df54ec00ae58..0656bae80357 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -56,7 +56,6 @@ python3Packages.buildPythonApplication rec {
     wrapGAppsHook4
     desktop-file-utils
     bash
-    fakeroot
     gobject-introspection
   ];
 
