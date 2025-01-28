From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrent-rasterbar: 2.0.10 -> 2.0.11
Date: Tue, 28 Jan 2025 13:45:48 +0000
Message-ID: <377560.patch.7aa016f96a27@nixpkgs.nixlore.dev>
In-Reply-To: <377560@nixpkgs.nixlore.dev>
References: <377560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377560/commits/7aa016f96a27aec33ab3180fbc51b35ca516f402
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
index 236b930a994d..b544b1c6f77e 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  version = "2.0.10";
+  version = "2.0.11";
 
   # Make sure we override python, so the correct version is chosen
   boostPython = boost.override {
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     owner = "arvidn";
     repo = "libtorrent";
     rev = "v${version}";
-    hash = "sha256-JrAYtoS8wNmmhbgnprD7vNz1N64ekIryjK77rAKTyaQ=";
+    hash = "sha256-iph42iFEwP+lCWNPiOJJOejISFF6iwkGLY9Qg8J4tyo=";
     fetchSubmodules = true;
   };
 
