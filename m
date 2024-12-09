From: "David Reaver" <me@davidreaver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prowlarr: remove jdreaver as maintainer
Date: Mon, 09 Dec 2024 16:41:39 +0000
Message-ID: <363639.patch.216e2bcc5eb3@nixpkgs.nixlore.dev>
In-Reply-To: <363639@nixpkgs.nixlore.dev>
References: <363639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363639/commits/216e2bcc5eb388ebeac5d26323e152495bc3d6b3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b7de0a3e7d12cf8c15935c2b9c316b1556eb2d2)
---
 nixos/tests/prowlarr.nix          | 2 +-
 pkgs/servers/prowlarr/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 663743546459..a1450972502e 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -2,7 +2,7 @@ import ./make-test-python.nix ({ lib, ... }:
 
 {
   name = "prowlarr";
-  meta.maintainers = with lib.maintainers; [ jdreaver ];
+  meta.maintainers = with lib.maintainers; [ ];
 
   nodes.machine =
     { pkgs, ... }:
diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
index 60e9a0d3b11b..71deeefa1851 100644
--- a/pkgs/servers/prowlarr/default.nix
+++ b/pkgs/servers/prowlarr/default.nix
@@ -62,7 +62,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://wiki.servarr.com/prowlarr";
     changelog = "https://github.com/Prowlarr/Prowlarr/releases/tag/v${version}";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ jdreaver ];
+    maintainers = with maintainers; [ ];
     mainProgram = "Prowlarr";
     platforms = [
       "aarch64-darwin"
