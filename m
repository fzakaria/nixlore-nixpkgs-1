From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] itsycal: quote paths
Date: Thu, 14 Nov 2024 18:22:03 +0000
Message-ID: <355957.patch.496a6080b28f@nixpkgs.nixlore.dev>
In-Reply-To: <355957@nixpkgs.nixlore.dev>
References: <355957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355957/commits/496a6080b28f24c0ca5e15d3b913f69487239ae9
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itsycal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/it/itsycal/package.nix b/pkgs/by-name/it/itsycal/package.nix
index 7e8d5b09002b..b70d750920c8 100644
--- a/pkgs/by-name/it/itsycal/package.nix
+++ b/pkgs/by-name/it/itsycal/package.nix
@@ -16,8 +16,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications/Itsycal.app
-    cp -R . $out/Applications/Itsycal.app
+    mkdir -p "$out/Applications/Itsycal.app"
+    cp -R . "$out/Applications/Itsycal.app"
 
     runHook postInstall
   '';
