From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] luau: add HeitorAugustoLN as a maintainer
Date: Sun, 04 May 2025 17:52:27 +0000
Message-ID: <404165.patch.781331efdd66@nixpkgs.nixlore.dev>
In-Reply-To: <404165@nixpkgs.nixlore.dev>
References: <404165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404165/commits/781331efdd66c8c6f4bbb28d97001e53f7034c53
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index f2165e4391a5..99c617172abc 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -51,7 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/luau-lang/luau/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ prince213 ];
+    maintainers = with lib.maintainers; [
+      prince213
+      HeitorAugustoLN
+    ];
     mainProgram = "luau";
   };
 })
