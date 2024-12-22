From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] paperlike-go: remove adisbladis as maintainer
Date: Sun, 22 Dec 2024 23:00:49 +0000
Message-ID: <367484.patch.4a35f2b7eb8a@nixpkgs.nixlore.dev>
In-Reply-To: <367484@nixpkgs.nixlore.dev>
References: <367484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367484/commits/4a35f2b7eb8a8ad8ca54fd1358d8805b620af9b2
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperlike-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paperlike-go/package.nix b/pkgs/by-name/pa/paperlike-go/package.nix
index 025858992328..0818476a55f7 100644
--- a/pkgs/by-name/pa/paperlike-go/package.nix
+++ b/pkgs/by-name/pa/paperlike-go/package.nix
@@ -23,7 +23,7 @@ buildGoModule {
     description = "Linux Go library and CLI utility to control a Dasung Paperlike display via I2C DDC";
     homepage = "https://github.com/leoluk/paperlike-go";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.adisbladis ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "paperlike-cli";
   };
