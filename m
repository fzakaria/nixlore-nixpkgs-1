From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devilutionx: fix incorrect license
Date: Wed, 18 Dec 2024 07:59:18 +0000
Message-ID: <366095.patch.16cbb03c7705@nixpkgs.nixlore.dev>
In-Reply-To: <366095@nixpkgs.nixlore.dev>
References: <366095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366095/commits/16cbb03c7705238282885e943524c8980983e403
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 7dfecaaf1cf768f33d2eb95a005f4a54c86bbed0)
---
 pkgs/games/devilutionx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
index 19c21d928426..87c6accaaad5 100644
--- a/pkgs/games/devilutionx/default.nix
+++ b/pkgs/games/devilutionx/default.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation rec {
     description = "Diablo build for modern operating systems";
     mainProgram = "devilutionx";
     longDescription = "In order to play this game a copy of diabdat.mpq is required. Place a copy of diabdat.mpq in ~/.local/share/diasurgical/devilution before executing the game.";
-    license = licenses.unlicense;
+    license = licenses.sustainableUse;
     maintainers = with maintainers; [
       karolchmist
       aanderse
