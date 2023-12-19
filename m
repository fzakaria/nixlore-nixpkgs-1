From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_argos:_unstable-20230404_=E2=86=92_unstable-2023-09?= =?utf-8?q?-26?=
Date: Tue, 19 Dec 2023 09:31:06 +0000
Message-ID: <275366.patch.8eb50c9217f3@nixpkgs.nixlore.dev>
In-Reply-To: <275366@nixpkgs.nixlore.dev>
References: <275366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275366/commits/8eb50c9217f37a5a80c006146f12bff4dcb60173
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for GNOME 45 support.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit cea1ae3633c1cffba0a43e2ca057d03afff9ac0d)
---
 pkgs/desktops/gnome/extensions/argos/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/argos/default.nix b/pkgs/desktops/gnome/extensions/argos/default.nix
index 83828b99b16d..cc12c5dc2015 100644
--- a/pkgs/desktops/gnome/extensions/argos/default.nix
+++ b/pkgs/desktops/gnome/extensions/argos/default.nix
@@ -1,14 +1,14 @@
 { fetchFromGitHub, lib, stdenv }:
 
 stdenv.mkDerivation rec {
-  pname = "argos-unstable";
-  version = "20230404";
+  pname = "argos";
+  version = "unstable-2023-09-26";
 
   src = fetchFromGitHub {
     owner = "p-e-w";
     repo = "argos";
-    rev = "e2d68ea23eed081fccaec06c384e2c5d2acb5b6b";
-    hash = "sha256-OJ/bUQkBQdlfEIqmneyUeIJoytTxyfibdyUDf3SJc0Q=";
+    rev = "adfaa31e8c08f7b59e9492891a7e6f753c29b35e";  # https://github.com/p-e-w/argos/pull/150
+    hash = "sha256-st8AeMRtkvM4M/Z70qopjw9Yx0t9l0DsUke4ClQtcBU=";
   };
 
   installPhase = ''
