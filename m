From: "Diogo" <me@diogodp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bun: add diogomdp as a maintainer
Date: Wed, 19 Jun 2024 11:27:54 +0000
Message-ID: <321002.patch.be91973b10d3@nixpkgs.nixlore.dev>
In-Reply-To: <321002@nixpkgs.nixlore.dev>
References: <321002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321002/commits/be91973b10d3c9082d9e272b9be20e2372da7936
X-GitHub-Login: diogomdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bun/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index a8272df9b24e..28820426e109 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -92,7 +92,7 @@ stdenvNoCC.mkDerivation rec {
       lgpl21Only # javascriptcore and webkit
     ];
     mainProgram = "bun";
-    maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower ];
+    maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower diogomdp ];
     platforms = builtins.attrNames passthru.sources;
     # Broken for Musl at 2024-01-13, tracking issue:
     # https://github.com/NixOS/nixpkgs/issues/280716
