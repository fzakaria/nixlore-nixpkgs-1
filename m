From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zx: change maintainer to jlbribeiro
Date: Sat, 04 May 2024 21:44:53 +0000
Message-ID: <309121.patch.f555d4ca3cd5@nixpkgs.nixlore.dev>
In-Reply-To: <309121@nixpkgs.nixlore.dev>
References: <309121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309121/commits/f555d4ca3cd5406d77c93d9882220a783fbced1e
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following https://github.com/NixOS/nixpkgs/issues/309047#issuecomment-2095530702,
I'm replacing @hlolli as zx maintainer.
---
 pkgs/tools/system/zx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/zx/default.nix b/pkgs/tools/system/zx/default.nix
index a1ae3947b701..f8e18a310629 100644
--- a/pkgs/tools/system/zx/default.nix
+++ b/pkgs/tools/system/zx/default.nix
@@ -22,7 +22,7 @@ buildNpmPackage rec {
     homepage = "https://github.com/google/zx";
     changelog = "https://github.com/google/zx/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hlolli ];
+    maintainers = with lib.maintainers; [ jlbribeiro ];
     mainProgram = "zx";
   };
 }
