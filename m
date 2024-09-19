From: "Dmitry Marakasov" <amdmi3@amdmi3.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sushi: use actual upstream url as homepage
Date: Thu, 19 Sep 2024 13:25:28 +0000
Message-ID: <343026.patch.9f3c106bf1be@nixpkgs.nixlore.dev>
In-Reply-To: <343026@nixpkgs.nixlore.dev>
References: <343026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343026/commits/9f3c106bf1beeed3b5cffd8530a35e3fb8d63019
X-GitHub-Login: AMDmi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sushi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sushi/package.nix b/pkgs/by-name/su/sushi/package.nix
index fa2f495ffd12..880fc60887d1 100644
--- a/pkgs/by-name/su/sushi/package.nix
+++ b/pkgs/by-name/su/sushi/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
   };
 
   meta = with lib; {
-    homepage = "https://en.wikipedia.org/wiki/Sushi_(software)";
+    homepage = "https://gitlab.gnome.org/GNOME/sushi";
     description = "Quick previewer for Nautilus";
     mainProgram = "sushi";
     maintainers = teams.gnome.members;
