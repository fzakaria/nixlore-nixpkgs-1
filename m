From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qpwgraph: format using nixpkgs-fmt
Date: Tue, 31 Oct 2023 22:32:45 +0000
Message-ID: <264683.patch.cde59cc24218@nixpkgs.nixlore.dev>
In-Reply-To: <264683@nixpkgs.nixlore.dev>
References: <264683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264683/commits/cde59cc24218d5af87f22b34f0f8b8b766c7050f
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/applications/audio/qpwgraph/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/qpwgraph/default.nix b/pkgs/applications/audio/qpwgraph/default.nix
index 06015b3fd545..d689191d1eea 100644
--- a/pkgs/applications/audio/qpwgraph/default.nix
+++ b/pkgs/applications/audio/qpwgraph/default.nix
@@ -1,6 +1,14 @@
-{ lib, stdenv, fetchFromGitLab
-, cmake, pkg-config, wrapQtAppsHook
-, qtbase, qtsvg, qtwayland, alsa-lib, pipewire
+{ lib
+, stdenv
+, fetchFromGitLab
+, cmake
+, pkg-config
+, wrapQtAppsHook
+, qtbase
+, qtsvg
+, qtwayland
+, alsa-lib
+, pipewire
 }:
 
 stdenv.mkDerivation rec {
