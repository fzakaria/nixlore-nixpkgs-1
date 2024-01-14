From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] remove trailing whitespaces
Date: Sun, 14 Jan 2024 06:28:31 +0000
Message-ID: <280874.patch.211d22eccc39@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/211d22eccc398f2d52b580283414381b43144f9b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/kuyen-icon-theme/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
index 09afc41c3cb6..da006d5215cc 100644
--- a/pkgs/data/icons/kuyen-icon-theme/default.nix
+++ b/pkgs/data/icons/kuyen-icon-theme/default.nix
@@ -15,10 +15,8 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-  
     mkdir -p $out/share/icons/kuyen-icons
     cp -r * $out/share/icons/kuyen-icons
-    
     runHook postInstall
   '';
 
