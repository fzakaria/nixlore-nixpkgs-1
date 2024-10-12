From: "dr56ekgbb" <dr56ekgbb@mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] mihomo-party: 1.4.7 -> 1.4.8
Date: Sat, 12 Oct 2024 16:16:55 +0000
Message-ID: <348111.patch.2728ae77e4a2@nixpkgs.nixlore.dev>
In-Reply-To: <348111@nixpkgs.nixlore.dev>
References: <348111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348111/commits/2728ae77e4a26b336c191db448f090f86031960c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mihomo-party/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mihomo-party/package.nix b/pkgs/by-name/mi/mihomo-party/package.nix
index d7096fded672..b4781cee7582 100644
--- a/pkgs/by-name/mi/mihomo-party/package.nix
+++ b/pkgs/by-name/mi/mihomo-party/package.nix
@@ -15,7 +15,7 @@
   libGL,
 }:
 let
-  version = "1.4.7";
+  version = "1.4.8";
   src =
     let
       inherit (stdenv.hostPlatform) system;
@@ -25,8 +25,8 @@ let
         aarch64-linux = "arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-aZrNtf5o7HXT8T9MEhcU7X2LWCRvTUZiCIgfJjfbKQs=";
-        aarch64-linux = "sha256-mCbSqhuAHy089QTA3lq0p+elvdYffouZD4Cv4FSxuC4=";
+        x86_64-linux = "sha256-nPnPvF3rCJWk2gI4gy2pZfWI+QrwaE55HKpvOhV/5T0=";
+        aarch64-linux = "sha256-zaUtbJ+uc+xNCb2pxxkg2kLQctTvXSAYRyTKAJ9+a5s=";
       };
     in
     fetchurl {
