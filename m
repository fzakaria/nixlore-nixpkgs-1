From: "emiliode" <eb531@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipe:7.2.27 -> 7.2.30
Date: Sat, 26 Oct 2024 21:54:23 +0000
Message-ID: <351533.patch.f7ed1d371115@nixpkgs.nixlore.dev>
In-Reply-To: <351533@nixpkgs.nixlore.dev>
References: <351533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351533/commits/f7ed1d371115c0ca07e9d934b69198d020b30c51
X-GitHub-Login: emiliode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to the most recent version of ipe. https://github.com/otfried/ipe/releases/tag/v7.2.30
---
 pkgs/applications/graphics/ipe/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/ipe/default.nix b/pkgs/applications/graphics/ipe/default.nix
index 131881341f79..0d905722d66a 100644
--- a/pkgs/applications/graphics/ipe/default.nix
+++ b/pkgs/applications/graphics/ipe/default.nix
@@ -23,11 +23,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ipe";
-  version = "7.2.27";
+  version = "7.2.30";
 
   src = fetchurl {
-    url = "https://github.com/otfried/ipe/releases/download/v${version}/ipe-${version}-src.tar.gz";
-    sha256 = "sha256-wx/bZy8kB7dpZsz58BeRGdS1BzbrIoafgEmLyFg7wZU=";
+    url = "https://github.com/otfried/ipe/archive/refs/tags/v${version}.tar.gz";
+    sha256 = "sha256-kihlDtxIrV3uq12SJy4kLpBvkNKSyQrxMqPyDZNUc1o=";
   };
 
   nativeBuildInputs = [ pkg-config copyDesktopItems wrapQtAppsHook ];
