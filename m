From: "JohnyLPM" <johnyparreirinhamarques@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] supergfxctl-plasmoid: correct modules inputs to comply with new formatter
Date: Mon, 27 May 2024 21:51:50 +0000
Message-ID: <315196.patch.f99aef14ca83@nixpkgs.nixlore.dev>
In-Reply-To: <315196@nixpkgs.nixlore.dev>
References: <315196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315196/commits/f99aef14ca83bc91c9c23f1e38a2205f1abbb5ee
X-GitHub-Login: Johny-LPM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/supergfxctl-plasmoid/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
index 1dbc8fdc871d..79433301e3d1 100644
--- a/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
+++ b/pkgs/applications/misc/supergfxctl-plasmoid/default.nix
@@ -1,10 +1,10 @@
-{ lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  gcc,
-  hicolor-icon-theme,
-  kdePackages
+{ lib
+, stdenv
+, fetchFromGitLab
+, cmake
+, gcc
+, hicolor-icon-theme
+, kdePackages
 }:
 
 stdenv.mkDerivation rec {
