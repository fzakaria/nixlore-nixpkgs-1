From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] unityhub: remove 2019 support since gconf is broken
Date: Sat, 05 Jul 2025 20:10:37 +0000
Message-ID: <422785.patch.3eb2467926ff@nixpkgs.nixlore.dev>
In-Reply-To: <422785@nixpkgs.nixlore.dev>
References: <422785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422785/commits/3eb2467926ff0a2eb980965f8a286f7c444c7739
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/unityhub/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/tools/unityhub/default.nix b/pkgs/development/tools/unityhub/default.nix
index 2c624dc3f848..d8ef79a9fbb9 100644
--- a/pkgs/development/tools/unityhub/default.nix
+++ b/pkgs/development/tools/unityhub/default.nix
@@ -101,12 +101,6 @@ stdenv.mkDerivation rec {
         clang
         git # for git-based packages in unity package manager
 
-        # Unity Editor 2019 specific dependencies
-        xorg.libXi
-        xorg.libXrender
-        gnome2.GConf
-        libcap
-
         # Unity Editor 6000 specific dependencies
         harfbuzz
         vulkan-loader
