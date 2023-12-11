From: "Alexey Orlenko" <alex@aqrln.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.prisma: 5.6.0 -> 5.7.0
Date: Mon, 11 Dec 2023 19:53:54 +0000
Message-ID: <273625.patch.2349750d7dad@nixpkgs.nixlore.dev>
In-Reply-To: <273625@nixpkgs.nixlore.dev>
References: <273625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273625/commits/2349750d7dada851ea677e3f5bf14913a081859b
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 68f95a2f3b02..fc339d639ded 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -260,7 +260,7 @@ final: prev: {
 
     src = fetchurl {
       url = "https://registry.npmjs.org/prisma/-/prisma-${version}.tgz";
-      hash = "sha256-ej3h4LlF/pkAYeDxePb7wMc8zrfxKMnrp1ogZLoFU+0=";
+      hash = "sha256-4qyM840NAULPb3Re8+Kxsy5HJqFMmH27wQ5JXn4BBXs=";
     };
     postInstall = with pkgs; ''
       wrapProgram "$out/bin/prisma" \
