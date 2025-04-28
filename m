From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pantheon-tweaks: Explicitly add wingpanel-indicator-sound
Date: Mon, 28 Apr 2025 13:36:29 +0000
Message-ID: <402544.patch.a6f596bb1e6f@nixpkgs.nixlore.dev>
In-Reply-To: <402544@nixpkgs.nixlore.dev>
References: <402544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402544/commits/a6f596bb1e6f9ed3280f7c0d460bd2554cf53842
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for the max volume setting in MiscPane.
---
 pkgs/by-name/pa/pantheon-tweaks/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/pantheon-tweaks/package.nix b/pkgs/by-name/pa/pantheon-tweaks/package.nix
index 546fe707a9b6..7ae7c5365cf3 100644
--- a/pkgs/by-name/pa/pantheon-tweaks/package.nix
+++ b/pkgs/by-name/pa/pantheon-tweaks/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
       elementary-terminal # io.elementary.terminal.settings
       granite7
       switchboard
+      wingpanel-indicator-sound # io.elementary.desktop.wingpanel.sound
     ]);
 
   mesonFlags = [
