From: "Korny666" <12656521+Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixing-station: 3.2.1 -> 3.3.0
Date: Fri, 11 Dec 2026 19:33:37 +0000
Message-ID: <600973.patch.edfc95eca832@nixpkgs.nixlore.dev>
In-Reply-To: <600973@nixpkgs.nixlore.dev>
References: <600973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600973/commits/edfc95eca8325aa0946da743e7fc5a2d0890b1ee
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixing-station/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index 04130dd3ee01..73dc50a5cb98 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixing-station";
-  version = "3.2.1";
+  version = "3.3.0";
 
   src = fetchzip {
-    url = "https://mixingstation.app/backend/api/web/download/archive/mixing-station-pc/update/${finalAttrs.version}";
-    name = "mixing-station-${finalAttrs.version}.zip";
+    url = "https://mixingstation.app/backend/api/web/download/update/mixing-station-pc/release";
+    name = "mixing-station-pc-${finalAttrs.version}.zip";
     extension = "zip";
-    hash = "sha256-HxP6m/nF2Sc0Im3fZutrWwUu36RVFjX7xPps7WT7s2Q=";
+    hash = "sha256-FsSPCrWSHTFT9X3vEtmE9zNasJVY3xEncSgU7Hza8IQ=";
     stripRoot = false;
   };
 
