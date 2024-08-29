From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup! home-assistant-custom-lovelace-modules.ha-floorplan: init at 1.0.44
Date: Thu, 29 Aug 2024 18:33:57 +0000
Message-ID: <338244.patch.fc295bb77d5a@nixpkgs.nixlore.dev>
In-Reply-To: <338244@nixpkgs.nixlore.dev>
References: <338244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338244/commits/fc295bb77d5a3d8754c460c39f83db8e3d131a0a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/ha-floorplan/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix
index b15791007177..ef4eeafc0316 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/ha-floorplan/default.nix
@@ -5,7 +5,7 @@
 }:
 
 buildNpmPackage rec {
-  pname = "ha-floorplan";
+  pname = "floorplan";
   version = "1.0.44";
 
   src = fetchFromGitHub {
