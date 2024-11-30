From: "imide" <imide@imide.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bun: add imide as maintainer
Date: Sat, 30 Nov 2024 20:39:47 +0000
Message-ID: <360548.patch.79ef8e5324d4@nixpkgs.nixlore.dev>
In-Reply-To: <360548@nixpkgs.nixlore.dev>
References: <360548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360548/commits/79ef8e5324d480e8789f13d9bd71be38476e28c1
X-GitHub-Login: imide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bun/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index eb5b74d6a9e3..c553ba7fea38 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -109,7 +109,7 @@ stdenvNoCC.mkDerivation rec {
       lgpl21Only # javascriptcore and webkit
     ];
     mainProgram = "bun";
-    maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower diogomdp ];
+    maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower diogomdp imide ];
     platforms = builtins.attrNames passthru.sources;
     # Broken for Musl at 2024-01-13, tracking issue:
     # https://github.com/NixOS/nixpkgs/issues/280716
