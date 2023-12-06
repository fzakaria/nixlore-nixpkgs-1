From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-lovelace-modules.light-entity-card: fix entrypoint
Date: Wed, 06 Dec 2023 03:31:31 +0000
Message-ID: <272403.patch.76671902e03c@nixpkgs.nixlore.dev>
In-Reply-To: <272403@nixpkgs.nixlore.dev>
References: <272403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272403/commits/76671902e03c55f6bdf22a74d44818202293bb39
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/light-entity-card/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix
index 0cdf9ee1677e..9c1e97b0f8ed 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix
@@ -27,7 +27,7 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
-  passthru.entrypoint = "light-entity-card";
+  passthru.entrypoint = "light-entity-card.js";
 
   meta = with lib; {
     description = "Control any light or switch entity";
