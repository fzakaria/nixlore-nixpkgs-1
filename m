From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! fixup! home-assistant-custom-lovelace-modules.timer-bar-card: init at 1.30.2
Date: Sat, 31 Aug 2024 09:34:49 +0000
Message-ID: <338584.patch.c40c9a7d7591@nixpkgs.nixlore.dev>
In-Reply-To: <338584@nixpkgs.nixlore.dev>
References: <338584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338584/commits/c40c9a7d7591275586ecc56f5b619d3b83b45bc8
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/timer-bar-card/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
index 1d9da150e37d..25f3d0cc3675 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/timer-bar-card/default.nix
@@ -30,7 +30,7 @@ buildNpmPackage rec {
   passthru.entrypoint = "timer-bar-card.js";
 
   meta = with lib; {
-    description = "";
+    description = "A progress bar display for Home Assistant timers";
     homepage = "https://github.com/rianadon/timer-bar-card";
     license = licenses.mit;
     maintainers = with maintainers; [ matthiasbeyer ];
