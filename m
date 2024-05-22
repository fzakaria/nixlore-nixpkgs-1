From: "OulipianSummer" <benbow.drew@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] everforest-gtk-theme: add maintainer
Date: Wed, 22 May 2024 19:08:25 +0000
Message-ID: <313761.patch.d6998b33fd56@nixpkgs.nixlore.dev>
In-Reply-To: <313761@nixpkgs.nixlore.dev>
References: <313761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313761/commits/d6998b33fd56cefbff5715ad08dca86f117ae537
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/everforest-gtk-theme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/themes/everforest-gtk-theme/default.nix b/pkgs/data/themes/everforest-gtk-theme/default.nix
index 811e2738ca6f..fa6ff419a30d 100644
--- a/pkgs/data/themes/everforest-gtk-theme/default.nix
+++ b/pkgs/data/themes/everforest-gtk-theme/default.nix
@@ -20,5 +20,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
     license = licenses.gpl3Only;
     platforms = platforms.unix;
+    maintainers = [ maintainers.OulipianSummer ];
   };
 }
