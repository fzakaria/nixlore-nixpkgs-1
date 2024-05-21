From: "goatastronaut0212" <goatastronaut0212@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ibus-engines.bamboo: remove superbo as maintainer
Date: Tue, 21 May 2024 06:38:34 +0000
Message-ID: <313316.patch.50be40524b38@nixpkgs.nixlore.dev>
In-Reply-To: <313316@nixpkgs.nixlore.dev>
References: <313316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313316/commits/50be40524b38e05afb12441f8ffbf74a023b8367
X-GitHub-Login: goatastronaut0212
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ------
 .../tools/inputmethods/ibus-engines/ibus-bamboo/default.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3c95e103d0d5..c912c0694d6a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19683,12 +19683,6 @@
     githubId = 36031171;
     name = "Supa";
   };
-  superbo = {
-    email = "supernbo@gmail.com";
-    github = "SuperBo";
-    githubId = 2666479;
-    name = "Y Nguyen";
-  };
   superherointj = {
     email = "sergiomarcelo@yandex.com";
     github = "superherointj";
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
index 04dbfb64ff96..8a6e69905d43 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
@@ -52,6 +52,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/BambooEngine/ibus-bamboo";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ astronaut0212 superbo ];
+    maintainers = with maintainers; [ astronaut0212 ];
   };
 }
