From: "Aleksana" <alexander.huang.y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pencil2d: correct description
Date: Tue, 29 Apr 2025 20:21:36 +0000
Message-ID: <402895.patch.6f5c4deba63b@nixpkgs.nixlore.dev>
In-Reply-To: <402895@nixpkgs.nixlore.dev>
References: <402895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402895/commits/6f5c4deba63b1030f78872a997b6fff24f798c55
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pencil2d/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/pencil2d/package.nix b/pkgs/by-name/pe/pencil2d/package.nix
index 1cf6310b36dd..0cb6cbd4a433 100644
--- a/pkgs/by-name/pe/pencil2d/package.nix
+++ b/pkgs/by-name/pe/pencil2d/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (FinalAttrs: {
   ];
 
   meta = {
-    description = "An easy, intuitive tool to make 2D hand-drawn animations";
+    description = "Easy, intuitive tool to make 2D hand-drawn animations";
     homepage = "https://www.pencil2d.org/";
     downloadPage = "https://github.com/pencil2d/pencil";
     license = lib.licenses.gpl2;
