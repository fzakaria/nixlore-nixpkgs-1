From: =?utf-8?q?Barth=C3=A9lemy_Vessemont?= <bvessemont@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crane: add mainProgram meta
Date: Wed, 27 Mar 2024 16:08:14 +0000
Message-ID: <299529.patch.96e1c0a91159@nixpkgs.nixlore.dev>
In-Reply-To: <299529@nixpkgs.nixlore.dev>
References: <299529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299529/commits/96e1c0a91159b428a0add45e7cd3f4c3fbce0133
X-GitHub-Login: BarthV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-containerregistry/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/go-containerregistry/default.nix b/pkgs/development/tools/go-containerregistry/default.nix
index 51ad526eef7c..858e2f198065 100644
--- a/pkgs/development/tools/go-containerregistry/default.nix
+++ b/pkgs/development/tools/go-containerregistry/default.nix
@@ -38,6 +38,7 @@ buildGoModule rec {
     description = "Tools for interacting with remote images and registries including crane and gcrane";
     homepage = "https://github.com/google/go-containerregistry";
     license = licenses.asl20;
+    mainProgram = "crane";
     maintainers = with maintainers; [ yurrriq ];
   };
 }
