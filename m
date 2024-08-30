From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! home-assistant-custom-lovelace-modules.weather-chart-card: init at 2.4.9
Date: Fri, 30 Aug 2024 11:42:25 +0000
Message-ID: <338388.patch.6cf4be40378c@nixpkgs.nixlore.dev>
In-Reply-To: <338388@nixpkgs.nixlore.dev>
References: <338388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338388/commits/6cf4be40378c2b87ec15bb0683e4d18e2ea0a6a3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/weather-chart-card/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
index 6a073fe4731d..d1fd6e32db0c 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-chart-card/default.nix
@@ -11,10 +11,10 @@ buildNpmPackage rec {
     owner = "mlamberts78";
     repo = "weather-chart-card";
     rev = "V${version}";
-    hash = "sha256-1wOIbA1tRlnbWJ/p/wAUpeDnz/Wzu+GmUammJ6VFxHc=";
+    hash = "sha256-1mM5zxBwYUqdoXQyyCJgaih+RlPL+VBWNNbFnErGSco=";
   };
 
-  npmDepsHash = "sha256-1HHbOt9HW+zJAhHEDy2V5eYyLv4e3OrUbnzqeJasSng=";
+  npmDepsHash = lib.fakeHash;
 
   installPhase = ''
     runHook preInstall
