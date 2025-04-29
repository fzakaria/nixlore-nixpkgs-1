From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moodle: 4.4.5 -> 4.4.8
Date: Tue, 29 Apr 2025 20:44:14 +0000
Message-ID: <402901.patch.eff41d985a80@nixpkgs.nixlore.dev>
In-Reply-To: <402901@nixpkgs.nixlore.dev>
References: <402901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402901/commits/eff41d985a8091f47bf9ad36756838d7c94841ea
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:
* CVE-2025-3647
* CVE-2025-3645
* CVE-2025-3644
* CVE-2025-3643
* CVE-2025-3642
* CVE-2025-3641
* CVE-2025-3640
* CVE-2025-3638
* CVE-2025-3637
* CVE-2025-3636
* CVE-2025-3635
* CVE-2025-3634
* CVE-2025-3627
* CVE-2025-3625
* CVE-2024-40446
* CVE-2025-32045
* CVE-2025-26533
* CVE-2025-26532
* CVE-2025-26531
* CVE-2024-38999
* CVE-2025-26530
* CVE-2025-26529
* CVE-2025-26528
* CVE-2025-26527
* CVE-2025-26526
* CVE-2025-26525

Changes:
https://moodledev.io/general/releases/4.4/4.4.8
https://moodledev.io/general/releases/4.4/4.4.7
https://moodledev.io/general/releases/4.4/4.4.6
https://moodledev.io/general/releases/4.4/4.4.5
---
 pkgs/servers/web-apps/moodle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
index 02596a079f36..02b04d6c11fb 100644
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ b/pkgs/servers/web-apps/moodle/default.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "4.4.5";
+  version = "4.4.8";
 
   versionParts = lib.take 2 (lib.splitVersion version);
   # 4.2 -> 402, 3.11 -> 311
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-CronmobN0OFZHhMCmruPae34j1FNrvMLO02q1VlQfgY=";
+    hash = "sha256-x7EOAc54yoe/L/cRK00swLRB3HESManuVIJExX2+laU=";
   };
 
   phpConfig = writeText "config.php" ''
