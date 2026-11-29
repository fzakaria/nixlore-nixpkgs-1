From: "Korny666" <12656521+Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mixing-station: 3.2.1 -> 3.3.0
Date: Sun, 29 Nov 2026 16:26:32 +0000
Message-ID: <595110.patch.1751bfe917b1@nixpkgs.nixlore.dev>
In-Reply-To: <595110@nixpkgs.nixlore.dev>
References: <595110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595110/commits/1751bfe917b18b6c14a11bf4ed210a7efe44ad67
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129162632.K6pi_exm2DV2XY_rnzhSr38DsLn-XyDiHZu7Ae0ugJ4@z>

---
 pkgs/by-name/mi/mixing-station/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index a7cdee1fbc5f..73dc50a5cb98 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixing-station";
-  version = "3.2.4";
+  version = "3.3.0";
 
   src = fetchzip {
     url = "https://mixingstation.app/backend/api/web/download/update/mixing-station-pc/release";
-    name = "mixing-station-${finalAttrs.version}.zip";
+    name = "mixing-station-pc-${finalAttrs.version}.zip";
     extension = "zip";
-    hash = "sha256-NGoH8c809QkZQ+vSLT+7CCa4YWi1v0OYqMBX7zbse+Q=";
+    hash = "sha256-FsSPCrWSHTFT9X3vEtmE9zNasJVY3xEncSgU7Hza8IQ=";
     stripRoot = false;
   };
 
