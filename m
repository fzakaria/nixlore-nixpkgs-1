From: "Hadrian Lau" <118540129+udontur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] judgel: remove maintainers
Date: Wed, 23 Apr 2025 08:53:54 +0000
Message-ID: <401069.patch.c9ab4987493f@nixpkgs.nixlore.dev>
In-Reply-To: <401069@nixpkgs.nixlore.dev>
References: <401069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401069/commits/c9ab4987493f9286afa5261fdc8f5ddc1970a622
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/judgel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ju/judgel/package.nix b/pkgs/by-name/ju/judgel/package.nix
index af5b2223cefc..732f7a602fb2 100644
--- a/pkgs/by-name/ju/judgel/package.nix
+++ b/pkgs/by-name/ju/judgel/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "Simple local C++ CLI judge";
     homepage = "https://github.com/udontur/judgel";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ udontur ];
+    # maintainers = with lib.maintainers; [ udontur ];
     mainProgram = "judgel";
     platforms = lib.intersectLists lib.platforms.linux lib.platforms.x86;
   };
