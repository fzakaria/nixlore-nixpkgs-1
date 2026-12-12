From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] daisydisk: 4.34.2 -> 4.34.5
Date: Sat, 12 Dec 2026 18:34:07 +0000
Message-ID: <601460.patch.7b6d5a389def@nixpkgs.nixlore.dev>
In-Reply-To: <601460@nixpkgs.nixlore.dev>
References: <601460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601460/commits/7b6d5a389defb2ace9cdcdb0e6d2f80839c54935
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daisydisk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daisydisk/package.nix b/pkgs/by-name/da/daisydisk/package.nix
index 3419cee31b3e..30d35529b985 100644
--- a/pkgs/by-name/da/daisydisk/package.nix
+++ b/pkgs/by-name/da/daisydisk/package.nix
@@ -10,11 +10,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "daisydisk";
-  version = "4.34.2";
+  version = "4.34.5";
 
   src = fetchzip {
     url = "https://daisydiskapp.com/download/DaisyDisk.zip";
-    hash = "sha256-lSV367twsKDp0e5TsVYfjYO5GPcjtteBCxmUIOrz+0E=";
+    hash = "sha256-Tci4m50n1kEitrhtNKgLVp9OLsnyzR0iM+PVXRtGqDQ=";
     stripRoot = false;
   };
 
