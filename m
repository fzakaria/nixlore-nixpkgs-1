From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] emblem: add aleksana as maintainer
Date: Wed, 19 Jun 2024 15:47:47 +0000
Message-ID: <321057.patch.cdff8ddb0bef@nixpkgs.nixlore.dev>
In-Reply-To: <321057@nixpkgs.nixlore.dev>
References: <321057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321057/commits/cdff8ddb0bef64e318f41c4da3e1d22b9948826b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/emblem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/emblem/default.nix b/pkgs/applications/graphics/emblem/default.nix
index 51c966e98753..6d1df382d10d 100644
--- a/pkgs/applications/graphics/emblem/default.nix
+++ b/pkgs/applications/graphics/emblem/default.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.gnome.org/World/design/emblem";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ figsoda foo-dogsquared ];
+    maintainers = with lib.maintainers; [ figsoda foo-dogsquared aleksana ];
   };
 }
