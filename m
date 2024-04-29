From: "Charlie Moog" <cmoog@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbor-tool: unbroken
Date: Mon, 29 Apr 2024 19:18:05 +0000
Message-ID: <307815.patch.7e1a34b91a18@nixpkgs.nixlore.dev>
In-Reply-To: <307815@nixpkgs.nixlore.dev>
References: <307815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307815/commits/7e1a34b91a1818cd035b509a9f028b8dd65bb69e
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index f66a166c2ce3..e46384d9396e 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -61459,7 +61459,6 @@ self: {
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "cbor-tool";
-       broken = true;
      }) {};
 
   "cborg" = callPackage
