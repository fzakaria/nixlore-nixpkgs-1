From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] remove trailing whitespaces
Date: Sun, 14 Jan 2024 06:28:29 +0000
Message-ID: <280874.patch.7c37320337fc@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/7c37320337fcc88aab75482315634a1f159578e6
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antu-icon-theme/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/antu-icon-theme/package.nix b/pkgs/by-name/an/antu-icon-theme/package.nix
index 6fa609c8b2ce..b06ba98c2186 100644
--- a/pkgs/by-name/an/antu-icon-theme/package.nix
+++ b/pkgs/by-name/an/antu-icon-theme/package.nix
@@ -15,10 +15,8 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    
     mkdir -p $out/share/icons/antu-icons
     cp -r * $out/share/icons/antu-icons
-    
     runHook postInstall
   '';
 
