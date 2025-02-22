From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] neomutt: add changelog and downloadPage
Date: Sat, 22 Feb 2025 17:18:56 +0000
Message-ID: <384297.patch.199b12981e60@nixpkgs.nixlore.dev>
In-Reply-To: <384297@nixpkgs.nixlore.dev>
References: <384297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384297/commits/199b12981e6099b65a243e7ef57f7367a3d4044d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ne/neomutt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
index 4aedc5d6783c..f4eba02c36b2 100644
--- a/pkgs/by-name/ne/neomutt/package.nix
+++ b/pkgs/by-name/ne/neomutt/package.nix
@@ -169,7 +169,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Small but very powerful text-based mail client";
+    changelog = "https://github.com/neomutt/neomutt/releases/tag/${finalAttrs.version}/CHANGELOG.md";
     mainProgram = "neomutt";
+    downloadPage = "https://github.com/neomutt/neomutt";
     homepage = "https://www.neomutt.org";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
