From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] src: 1.32 -> 1.33
Date: Wed, 03 Jan 2024 06:42:20 +0000
Message-ID: <278430.patch.226769874bc5@nixpkgs.nixlore.dev>
In-Reply-To: <278430@nixpkgs.nixlore.dev>
References: <278430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278430/commits/226769874bc5a857530cc63f0a98e4f2a2e002b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/src/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/src/default.nix b/pkgs/applications/version-management/src/default.nix
index 5ac391977598..a3d27f217bb2 100644
--- a/pkgs/applications/version-management/src/default.nix
+++ b/pkgs/applications/version-management/src/default.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "src";
-  version = "1.32";
+  version = "1.33";
 
   src = fetchurl {
     url = "http://www.catb.org/~esr/src/${pname}-${version}.tar.gz";
-    sha256 = "sha256-CSA1CmPvXuOl9PzX97/soGRq2HHBcYuA5PepOVMaMWU=";
+    sha256 = "sha256-/04bfQ+eD3cPs8CcR+V2RDvu7bxBG+f/c9pj+6fsZ/0=";
   };
 
   nativeBuildInputs = [
