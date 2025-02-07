From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rectangle: quote paths
Date: Fri, 07 Feb 2025 14:07:06 +0000
Message-ID: <380096.patch.af4ce091cfcd@nixpkgs.nixlore.dev>
In-Reply-To: <380096@nixpkgs.nixlore.dev>
References: <380096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380096/commits/af4ce091cfcdb6ddcc1fe967fca2cd9f91c44a22
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rectangle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index 31b35cb8a3d9..a2a2f9bfd991 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -22,8 +22,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/Applications
-    mv Rectangle.app $out/Applications
+    mkdir -p "$out/Applications"
+    mv Rectangle.app "$out/Applications"
 
     runHook postInstall
   '';
