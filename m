From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wesnoth: set meta.changelog
Date: Thu, 22 May 2025 09:49:52 +0000
Message-ID: <409690.patch.8247e3ab65cb@nixpkgs.nixlore.dev>
In-Reply-To: <409690@nixpkgs.nixlore.dev>
References: <409690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409690/commits/8247e3ab65cb78071bf3ab9c6811f43bdc4987a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4601a7333dfc656c18a2689d91b6d05edad2dace)
---
 pkgs/games/wesnoth/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index 1804265ed9ce..a38830086375 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -114,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     homepage = "https://www.wesnoth.org/";
+    changelog = "https://github.com/wesnoth/wesnoth/blob/${finalAttrs.version}/changelog.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       abbradar
