From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: add 'draw.io' to description to improve search discoverability
Date: Mon, 17 Mar 2025 11:27:33 +0000
Message-ID: <390639.patch.da737021af3d@nixpkgs.nixlore.dev>
In-Reply-To: <390639@nixpkgs.nixlore.dev>
References: <390639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390639/commits/da737021af3d836172c85ca8631e5028cf311b28
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/drawio/default.nix  | 2 +-
 pkgs/applications/graphics/drawio/headless.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/drawio/default.nix b/pkgs/applications/graphics/drawio/default.nix
index 3a81df70ff46..e3e816116831 100644
--- a/pkgs/applications/graphics/drawio/default.nix
+++ b/pkgs/applications/graphics/drawio/default.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    description = "Desktop application for creating diagrams";
+    description = "Desktop version of draw.io for creating diagrams";
     homepage = "https://about.draw.io/";
     license = with lib.licenses; [
       # The LICENSE file of https://github.com/jgraph/drawio claims Apache License Version 2.0 again since https://github.com/jgraph/drawio/commit/5b2e73471e4fea83d681f0cec5d1aaf7c3884996
diff --git a/pkgs/applications/graphics/drawio/headless.nix b/pkgs/applications/graphics/drawio/headless.nix
index b7880e791fa6..42dac38fe048 100644
--- a/pkgs/applications/graphics/drawio/headless.nix
+++ b/pkgs/applications/graphics/drawio/headless.nix
@@ -33,7 +33,7 @@ writeTextFile {
   meta = with lib; {
     description = "xvfb wrapper around drawio";
     longDescription = ''
-      A wrapper around drawio for running in headless environments.
+      A wrapper around drawio (draw.io) for running in headless environments.
       Runs drawio under xvfb-run, with configuration going to a temporary
       directory.
     '';
