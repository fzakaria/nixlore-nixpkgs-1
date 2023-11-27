From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diebahn: add meta.mainProgram
Date: Mon, 27 Nov 2023 17:21:46 +0000
Message-ID: <270453.patch.a1e020cac85a@nixpkgs.nixlore.dev>
In-Reply-To: <270453@nixpkgs.nixlore.dev>
References: <270453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270453/commits/a1e020cac85ab1c8957da84d065949bf474413c5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diebahn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/diebahn/default.nix b/pkgs/applications/misc/diebahn/default.nix
index c8ca56fb9f63..d8ac3cac8b5b 100644
--- a/pkgs/applications/misc/diebahn/default.nix
+++ b/pkgs/applications/misc/diebahn/default.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation rec {
     description = "Travel with all your train information in one place";
     homepage = "https://gitlab.com/schmiddi-on-mobile/diebahn";
     license = lib.licenses.gpl3Plus;
+    mainProgram = "diebahn";
     maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
