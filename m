From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lomiri.lomiri-music-app: Satisfy MediaScanner2 QML dependency
Date: Tue, 27 May 2025 20:48:36 +0000
Message-ID: <411529.patch.e2e45aef3383@nixpkgs.nixlore.dev>
In-Reply-To: <411529@nixpkgs.nixlore.dev>
References: <411529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411529/commits/e2e45aef3383d74193dfd22c3668b99e3d1fad3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of relying on Lomiri to have installed it & put it on QML2_IMPORT_PATH.

(cherry picked from commit b05fd9403e3cbc45817ddac8d0d452e686d388e9)
---
 pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix
index c80eebf96503..34654e838795 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-music-app/default.nix
@@ -11,6 +11,7 @@
   lomiri-content-hub,
   lomiri-thumbnailer,
   lomiri-ui-toolkit,
+  mediascanner2,
   qtbase,
   qtdeclarative,
   qtmultimedia,
@@ -56,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       lomiri-content-hub
       lomiri-thumbnailer
       lomiri-ui-toolkit
+      mediascanner2
       qtmultimedia
       qtsystems
     ]
