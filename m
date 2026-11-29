From: "Korny666" <12656521+Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mixing-station: 3.2.1 -> 3.2.4
Date: Sun, 29 Nov 2026 16:26:30 +0000
Message-ID: <595110.patch.fb33ff647805@nixpkgs.nixlore.dev>
In-Reply-To: <595110@nixpkgs.nixlore.dev>
References: <595110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595110/commits/fb33ff647805362a3ca702688306d1e70bfd708a
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129162630.z7ZkRxJDqSLo6DMUs3lmGhpcjHMnxZEtghpirgoABJ8@z>

---
 pkgs/by-name/mi/mixing-station/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index 04130dd3ee01..a7cdee1fbc5f 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixing-station";
-  version = "3.2.1";
+  version = "3.2.4";
 
   src = fetchzip {
-    url = "https://mixingstation.app/backend/api/web/download/archive/mixing-station-pc/update/${finalAttrs.version}";
+    url = "https://mixingstation.app/backend/api/web/download/update/mixing-station-pc/release";
     name = "mixing-station-${finalAttrs.version}.zip";
     extension = "zip";
-    hash = "sha256-HxP6m/nF2Sc0Im3fZutrWwUu36RVFjX7xPps7WT7s2Q=";
+    hash = "sha256-NGoH8c809QkZQ+vSLT+7CCa4YWi1v0OYqMBX7zbse+Q=";
     stripRoot = false;
   };
 
