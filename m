From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swego: add changelog to meta
Date: Thu, 27 Mar 2025 02:14:28 +0000
Message-ID: <393591.patch.aba69feae99f@nixpkgs.nixlore.dev>
In-Reply-To: <393591@nixpkgs.nixlore.dev>
References: <393591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393591/commits/aba69feae99f5a9c850fc8f1ce51f108a75e48b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swego/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swego/package.nix b/pkgs/by-name/sw/swego/package.nix
index d0d54d94703a..71e814cfb5a7 100644
--- a/pkgs/by-name/sw/swego/package.nix
+++ b/pkgs/by-name/sw/swego/package.nix
@@ -34,7 +34,8 @@ buildGoModule rec {
       SimpleHTTPServer but with many features.
     '';
     homepage = "https://github.com/nodauf/Swego";
-    license = with licenses; [ gpl2Only ];
+    changelog = "https://github.com/nodauf/Swego/releases/tag/${src.tag}";
+    license = licenses.gpl2Only;
     maintainers = with maintainers; [ fab ];
     # darwin crashes with:
     # src/controllers/parsingArgs.go:130:4: undefined: PrintEmbeddedFiles
