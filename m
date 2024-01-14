From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] remove trailing whitespaces
Date: Sun, 14 Jan 2024 06:28:32 +0000
Message-ID: <280874.patch.1cc61aba47f6@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874/commits/1cc61aba47f63ce54b7e5bdfaa2829aea53584fe
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/antu-icon-theme/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/data/icons/antu-icon-theme/default.nix b/pkgs/data/icons/antu-icon-theme/default.nix
index 7f55b9c4e442..f370c14c051a 100644
--- a/pkgs/data/icons/antu-icon-theme/default.nix
+++ b/pkgs/data/icons/antu-icon-theme/default.nix
@@ -15,10 +15,8 @@ stdenvNoCC.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    
     mkdir -p $out/share/icons/antu-icons
     cp -r * $out/share/icons/antu-icons
-    
     runHook postInstall
   '';
 
