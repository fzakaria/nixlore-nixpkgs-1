From: "Illia Ostapyshyn" <illia@yshyn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openttd-jgrpp: Set meta.mainProgram
Date: Sat, 02 Nov 2024 18:32:03 +0000
Message-ID: <353192.patch.12caeb359612@nixpkgs.nixlore.dev>
In-Reply-To: <353192@nixpkgs.nixlore.dev>
References: <353192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353192/commits/12caeb3596122765aa083c1c40ce594dae15de42
X-GitHub-Login: iostapyshyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openttd/jgrpp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/openttd/jgrpp.nix b/pkgs/games/openttd/jgrpp.nix
index fa8bda67b4aa..72735402047e 100644
--- a/pkgs/games/openttd/jgrpp.nix
+++ b/pkgs/games/openttd/jgrpp.nix
@@ -16,6 +16,7 @@ openttd.overrideAttrs (oldAttrs: rec {
   meta = {
     homepage = "https://github.com/JGRennison/OpenTTD-patches";
     changelog = "https://github.com/JGRennison/OpenTTD-patches/blob/jgrpp-${version}/jgrpp-changelog.md";
+    mainProgram = "openttd";
   };
 
 })
