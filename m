From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.libfm-qt: remove unused pcre dependency
Date: Thu, 29 May 2025 15:56:34 +0000
Message-ID: <412118.patch.16eed6126a7b@nixpkgs.nixlore.dev>
In-Reply-To: <412118@nixpkgs.nixlore.dev>
References: <412118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412118/commits/16eed6126a7b54081b8df1e85cdde4818be601a6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxqt/libfm-qt/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index f6b5f4feb83f..9e632a68b8a0 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -11,7 +11,6 @@
   lxqt-build-tools,
   lxqt-menu-data,
   menu-cache,
-  pcre,
   pkg-config,
   qttools,
   wrapQtAppsHook,
@@ -52,7 +51,6 @@ stdenv.mkDerivation rec {
     libxcb
     lxqt-menu-data
     menu-cache
-    pcre
   ] ++ (lib.optionals (lib.versionAtLeast "2.0.0" version) [ qtx11extras ]);
 
   passthru.updateScript = gitUpdater { };
