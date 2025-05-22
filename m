From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wesnoth: set meta.changelog
Date: Thu, 22 May 2025 07:25:02 +0000
Message-ID: <409664.patch.4601a7333dfc@nixpkgs.nixlore.dev>
In-Reply-To: <409664@nixpkgs.nixlore.dev>
References: <409664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409664/commits/4601a7333dfc656c18a2689d91b6d05edad2dace
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
