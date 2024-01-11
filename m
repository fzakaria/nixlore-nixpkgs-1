From: "Yisrael Dov Lebow" <lebow@lebowtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] update solarus to 1.6.5
Date: Thu, 11 Jan 2024 09:04:26 +0000
Message-ID: <280220.patch.93b90a3b8808@nixpkgs.nixlore.dev>
In-Reply-To: <280220@nixpkgs.nixlore.dev>
References: <280220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280220/commits/93b90a3b88086acc5b434c897e37ef7455b932e7
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/solarus/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/solarus/default.nix b/pkgs/games/solarus/default.nix
index 0e95a77a7cd4..5800de79187a 100644
--- a/pkgs/games/solarus/default.nix
+++ b/pkgs/games/solarus/default.nix
@@ -5,13 +5,13 @@
 
 mkDerivation rec {
   pname = "solarus";
-  version = "1.6.4";
+  version = "1.6.5";
 
   src = fetchFromGitLab {
     owner = "solarus-games";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sbdlf+R9OskDQ5U5rqUX2gF8l/fj0sDJv6BL7H1I1Ng=";
+    sha256 = "sha256-LaJKpvwKiN/k2bZuZCNG7v5sYRBGOJfToGJLePFryVs=";
   };
 
   outputs = [ "out" "lib" "dev" ];
@@ -22,10 +22,6 @@ mkDerivation rec {
     openal libmodplug libvorbis
     qtbase glm ];
 
-  preFixup = ''
-    mkdir $lib/
-    mv $out/lib $lib
-  '';
 
   meta = with lib; {
     description = "A Zelda-like ARPG game engine";
