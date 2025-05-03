From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] rojo: add HeitorAugustoLN as a maintainer
Date: Sat, 03 May 2025 15:41:27 +0000
Message-ID: <403942.patch.74f6f2f3c535@nixpkgs.nixlore.dev>
In-Reply-To: <403942@nixpkgs.nixlore.dev>
References: <403942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403942/commits/74f6f2f3c53521d73ce71c67786e635855901f5b
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rojo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rojo/package.nix b/pkgs/by-name/ro/rojo/package.nix
index 98ba0af5c25d..6b17b94a2e36 100644
--- a/pkgs/by-name/ro/rojo/package.nix
+++ b/pkgs/by-name/ro/rojo/package.nix
@@ -43,6 +43,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       Tool designed to enable Roblox developers to use professional-grade software engineering tools.
     '';
     mainProgram = "rojo";
-    maintainers = with lib.maintainers; [ wackbyte ];
+    maintainers = with lib.maintainers; [
+      wackbyte
+      HeitorAugustoLN
+    ];
   };
 })
