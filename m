From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openasar: add jopejoe1 and Scrumplex as maintainer
Date: Mon, 29 Apr 2024 20:39:55 +0000
Message-ID: <307836.patch.50455b866f01@nixpkgs.nixlore.dev>
In-Reply-To: <307836@nixpkgs.nixlore.dev>
References: <307836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307836/commits/50455b866f01d44aec1ae2a21ce094ba5a4f2e58
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openasar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openasar/package.nix b/pkgs/by-name/op/openasar/package.nix
index 8ab0f4a61650..219b7809dcb9 100644
--- a/pkgs/by-name/op/openasar/package.nix
+++ b/pkgs/by-name/op/openasar/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     description = "Open-source alternative of Discord desktop's \"app.asar\".";
     homepage = "https://openasar.dev";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ Scrumplex jopejoe1 ];
     platforms = nodejs.meta.platforms;
   };
 }
