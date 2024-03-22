From: "Nikolay Petrov" <sungon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fix zitadel hash
Date: Fri, 22 Mar 2024 23:58:31 +0000
Message-ID: <298208.patch.0f0b8233185a@nixpkgs.nixlore.dev>
In-Reply-To: <298208@nixpkgs.nixlore.dev>
References: <298208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298208/commits/0f0b8233185a4203b9d7cbcf88ce0b1966646596
X-GitHub-Login: ingon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zitadel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index cb5888bab476..2ceb88b2c920 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -92,7 +92,7 @@ let
       protoc-gen-zitadel
     ];
     outputPath = ".artifacts";
-    hash = "sha256-3qDVY2CvtY8lZDr+p5i0vV6zZ5KyTtxBLyV7Os9KuIw=";
+    hash = "sha256-ntIKudNFBs7kHjK7cfzbOfDCA6J8uvJRUbCTa6afK/I=";
   };
 in
 buildGoModule rec {
