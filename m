From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] karabiner-elements: 14.13.0 -> 15.0.0
Date: Sun, 18 Aug 2024 22:55:39 +0000
Message-ID: <335700.patch.ea09687d5fa1@nixpkgs.nixlore.dev>
In-Reply-To: <335700@nixpkgs.nixlore.dev>
References: <335700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335700/commits/ea09687d5fa113ff6bdaba5e79850d99334664bd
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pqrs-org/Karabiner-Elements/releases/tag/v15.0.0
Diff: https://github.com/pqrs-org/Karabiner-Elements/compare/v14.13.0...v15.0.0
---
 pkgs/os-specific/darwin/karabiner-elements/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/karabiner-elements/default.nix b/pkgs/os-specific/darwin/karabiner-elements/default.nix
index ac8eac4ab623..5239bc73b842 100644
--- a/pkgs/os-specific/darwin/karabiner-elements/default.nix
+++ b/pkgs/os-specific/darwin/karabiner-elements/default.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karabiner-elements";
-  version = "14.13.0";
+  version = "15.0.0";
 
   src = fetchurl {
     url = "https://github.com/pqrs-org/Karabiner-Elements/releases/download/v${finalAttrs.version}/Karabiner-Elements-${finalAttrs.version}.dmg";
-    sha256 = "sha256-gmJwoht/Tfm5qMecmq1N6PSAIfWOqsvuHU8VDJY8bLw=";
+    hash = "sha256-xWCsbkP9cVnDjWFTgWl5KrR7wEpcQYM4Md99pTI/l14=";
   };
 
   outputs = [
