From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/24] remove trailing whitespaces
Date: Sun, 14 Jan 2024 06:28:30 +0000
Message-ID: <280874.patch.786336362412@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/7863363624121067b73f51836579e38a6fc0b315
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kuyen-icon-theme/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ku/kuyen-icon-theme/package.nix b/pkgs/by-name/ku/kuyen-icon-theme/package.nix
index b49c88a73f9b..0c286c83cdd8 100644
--- a/pkgs/by-name/ku/kuyen-icon-theme/package.nix
+++ b/pkgs/by-name/ku/kuyen-icon-theme/package.nix
@@ -15,10 +15,8 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-  
     mkdir -p $out/share/icons/kuyen-icons
     cp -r * $out/share/icons/kuyen-icons
-    
     runHook postInstall
   '';
 
