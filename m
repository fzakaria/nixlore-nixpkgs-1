From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amp-cli: 0.0.1796068833-g61a0bf -> 0.0.1796976049-g67bbf6
Date: Fri, 11 Dec 2026 12:08:20 +0000
Message-ID: <600758.patch.dba124fe103a@nixpkgs.nixlore.dev>
In-Reply-To: <600758@nixpkgs.nixlore.dev>
References: <600758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600758/commits/dba124fe103a34c58cb570605915f815b033dcd8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index e61f4f8c5e40..0723c4e3fec4 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -26,7 +26,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "amp-cli";
-  version = "0.0.1796068833-g61a0bf";
+  version = "0.0.1796976049-g67bbf6";
 
   src = finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system};
 
@@ -77,9 +77,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         url = "https://static.ampcode.com/cli/${finalAttrs.version}/amp-${platform}.gz";
         hash =
           {
-            x86_64-linux = "sha256-qJ6tkcJRrTp6fRpGOHiANsBim3A/LS2krUW4bMliP/A=";
-            aarch64-linux = "sha256-58yWRiahGZpaQTDfTPwhOwk3y+8H1k3EhIHVhFbAJ2c=";
-            aarch64-darwin = "sha256-9sykbIEeg3BvIs7UPIfTuux6x1QTehecOXy7Psr21MY=";
+            x86_64-linux = "sha256-pm1grACU+gP0ggVSDg3k/psm+CescvUfJYMP43OIJ/4=";
+            aarch64-linux = "sha256-gYy0xBCQYbkNG1aiaSbngvea05H8VWppsto/bnjyxc0=";
+            aarch64-darwin = "sha256-WlZRfda412p+pWolLEH18Wn7M0rvDcbiLubEMvlBXLc=";
           }
           .${system'};
       }
