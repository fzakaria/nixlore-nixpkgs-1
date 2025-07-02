From: "backtail" <accounts@maxgenson.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix formatting
Date: Wed, 02 Jul 2025 21:23:56 +0000
Message-ID: <421914.patch.eebcaa95be02@nixpkgs.nixlore.dev>
In-Reply-To: <421914@nixpkgs.nixlore.dev>
References: <421914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421914/commits/eebcaa95be021fab69338f5751cab89e7519d0dd
X-GitHub-Login: backtail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/midisnoop/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/midisnoop/default.nix b/pkgs/applications/audio/midisnoop/default.nix
index 15dcf955a17a..47c0223e5fa8 100644
--- a/pkgs/applications/audio/midisnoop/default.nix
+++ b/pkgs/applications/audio/midisnoop/default.nix
@@ -1,4 +1,6 @@
-{ pkgs ? import <nixpkgs> {} }:
+{
+  pkgs ? import <nixpkgs> { },
+}:
 
 pkgs.stdenv.mkDerivation {
   pname = "midisnoop";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47c7e17b9bf5..4e551be40c2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13091,7 +13091,7 @@ with pkgs;
 
   mixxx = qt6Packages.callPackage ../applications/audio/mixxx { };
 
-  midisnoop = callPackage ../applications/audio/midisnoop {};
+  midisnoop = callPackage ../applications/audio/midisnoop { };
 
   mldonkey = callPackage ../applications/networking/p2p/mldonkey {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
