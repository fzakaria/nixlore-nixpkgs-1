From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] bartender: use `lib.platforms.darwin`
Date: Mon, 09 Dec 2024 16:31:28 +0000
Message-ID: <363633.patch.1ce70ec91397@nixpkgs.nixlore.dev>
In-Reply-To: <363633@nixpkgs.nixlore.dev>
References: <363633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363633/commits/1ce70ec91397db6f390705734faba0905bd14d9b
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bartender/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/bartender/package.nix b/pkgs/by-name/ba/bartender/package.nix
index 6ffd91313441..6590a7463dad 100644
--- a/pkgs/by-name/ba/bartender/package.nix
+++ b/pkgs/by-name/ba/bartender/package.nix
@@ -70,9 +70,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       stepbrobd
       DimitarNestorov
     ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-    ];
+    platforms = lib.platforms.darwin;
   };
 })
