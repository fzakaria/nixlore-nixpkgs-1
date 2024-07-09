From: "SamLukeYes" <samlukeyes@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xonsh: remove indefinite article from meta.description
Date: Tue, 09 Jul 2024 11:24:31 +0000
Message-ID: <325813.patch.52e3f9dbf40d@nixpkgs.nixlore.dev>
In-Reply-To: <325813@nixpkgs.nixlore.dev>
References: <325813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325813/commits/52e3f9dbf40d7b0c4bfebee96ad021101dde45bc
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: éclairevoyant <848000+eclairevoyant@users.noreply.github.com>
---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 5d2ec15cc403..76c90af0a8f4 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -113,7 +113,7 @@ let
 
     meta = {
       homepage = "https://xon.sh/";
-      description = "A Python-ish, BASHwards-compatible shell";
+      description = "Python-ish, BASHwards-compatible shell";
       changelog = "https://github.com/xonsh/xonsh/raw/main/CHANGELOG.rst";
       license = with lib.licenses; [ bsd3 ];
       mainProgram = "xonsh";
