From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wootility: set license to unfree
Date: Sat, 22 Jun 2024 03:47:46 +0000
Message-ID: <321659.patch.7663ec0316c8@nixpkgs.nixlore.dev>
In-Reply-To: <321659@nixpkgs.nixlore.dev>
References: <321659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321659/commits/7663ec0316c813cf79ca5a69fc695e7a39f6c30e
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/tools/misc/wootility/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/wootility/default.nix b/pkgs/tools/misc/wootility/default.nix
index 9cf6d5388803..c5477bb83844 100644
--- a/pkgs/tools/misc/wootility/default.nix
+++ b/pkgs/tools/misc/wootility/default.nix
@@ -46,7 +46,7 @@ appimageTools.wrapType2 rec {
     homepage = "https://wooting.io/wootility";
     description = "Customization and management software for Wooting keyboards";
     platforms = [ "x86_64-linux" ];
-    license = "unknown";
+    license = licenses.unfree;
     maintainers = with maintainers; [ davidtwco sodiboo ];
     mainProgram = "wootility";
   };
