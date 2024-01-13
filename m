From: "Pavel Sobolev" <paveloomm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] identity: remove `paveloom` from maintainers
Date: Sat, 13 Jan 2024 16:04:00 +0000
Message-ID: <280761.patch.8c2e8070f3ab@nixpkgs.nixlore.dev>
In-Reply-To: <280761@nixpkgs.nixlore.dev>
References: <280761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280761/commits/8c2e8070f3ab3a15c5339038b614e30d7b57a7b8
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/identity/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/identity/default.nix b/pkgs/applications/graphics/identity/default.nix
index 55e13d7016fa..a17ecf7a6fb2 100644
--- a/pkgs/applications/graphics/identity/default.nix
+++ b/pkgs/applications/graphics/identity/default.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/YaLTeR/identity";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ paveloom ];
+    maintainers = with maintainers; [ ];
   };
 }
