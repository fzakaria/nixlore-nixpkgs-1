From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fixup! home-assistant-custom-lovelace-modules.timer-bar-card: init at 1.30.2
Date: Sat, 31 Aug 2024 09:34:48 +0000
Message-ID: <338584.patch.4b7c686c433c@nixpkgs.nixlore.dev>
In-Reply-To: <338584@nixpkgs.nixlore.dev>
References: <338584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338584/commits/4b7c686c433c6080d89920fbbfb5565078c72dfc
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/timer-bar-card/default.nix      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
index f7ff7eb69425..1d9da150e37d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
@@ -11,10 +11,12 @@ buildNpmPackage rec {
     owner = "rianadon";
     repo = "timer-bar-card";
     rev = "v${version}";
-    hash = "sha256-o1OIbA1tRlnbWJ/p/wAUpeDnz/Wzu+GmUammJ6VFxHc=";
+    hash = "sha256-iPfLZ87+vTwP5MAbielbP+1IayN9L0N26yLmggtKeVM=";
   };
 
-  npmDepsHash = "sha256-x1HbOt9HW+zJAhHEDy2V5eYyLv4e3OrUbnzqeJasSng=";
+  npmDepsHash = "sha256-nFLWixY6gt6qNarg8u9lpXb6IBN9RJPbGFeOAL5q1Yk=";
+
+  makeCacheWritable = true;
 
   installPhase = ''
     runHook preInstall
