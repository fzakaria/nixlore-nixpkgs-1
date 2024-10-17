From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] subsurface: remove adisbladis as maintainer
Date: Thu, 17 Oct 2024 02:38:55 +0000
Message-ID: <349184.patch.9ea655f403d4@nixpkgs.nixlore.dev>
In-Reply-To: <349184@nixpkgs.nixlore.dev>
References: <349184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349184/commits/9ea655f403d4988a2ea2f5efeae86659ea9eed8c
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/subsurface/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index 4308f9769266..f1ebdb98c1c8 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -168,7 +168,7 @@ stdenv.mkDerivation {
     '';
     homepage = "https://subsurface-divelog.org";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ mguentner adisbladis ];
+    maintainers = with maintainers; [ mguentner ];
     platforms = platforms.all;
   };
 }
