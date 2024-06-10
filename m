From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stats: 2.10.15 -> 2.10.16
Date: Mon, 10 Jun 2024 23:12:54 +0000
Message-ID: <318928.patch.30353bf66683@nixpkgs.nixlore.dev>
In-Reply-To: <318928@nixpkgs.nixlore.dev>
References: <318928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318928/commits/30353bf66683fd109ff5fbf355b7f39c2b1aa2c2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/exelban/stats/compare/v2.10.15...v2.10.16
Changelog: https://github.com/exelban/stats/releases/tag/v2.10.16
(cherry picked from commit c28e7b6bf107dddd780a0dcd7080aa2b2b06a672)
---
 pkgs/by-name/st/stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index c63d8621ac46..af74d5bdf103 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stats";
-  version = "2.10.15";
+  version = "2.10.16";
 
   src = fetchurl {
     url = "https://github.com/exelban/stats/releases/download/v${finalAttrs.version}/Stats.dmg";
-    hash = "sha256-q6FQQDHib79r0pwNli08fZfzWl8eze1SM1VNQlA2dMo=";
+    hash = "sha256-fSn4qZMXRlWxqIZ2Jh1anLQPbx/TqHA7UFRq+pR3o+4=";
   };
 
   sourceRoot = ".";
