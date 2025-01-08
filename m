From: "atagen" <atagen@boss.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sirula: add maintainer atagen
Date: Wed, 08 Jan 2025 01:15:15 +0000
Message-ID: <371977.patch.e22fb5eb86f5@nixpkgs.nixlore.dev>
In-Reply-To: <371977@nixpkgs.nixlore.dev>
References: <371977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371977/commits/e22fb5eb86f5266f23c38c22b09c16129636b07a
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sirula/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sirula/package.nix b/pkgs/by-name/si/sirula/package.nix
index 9b804d8c1328..38ccc847fdf5 100644
--- a/pkgs/by-name/si/sirula/package.nix
+++ b/pkgs/by-name/si/sirula/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
     description = "Simple app launcher for wayland written in rust";
     homepage = "https://github.com/DorianRudolph/sirula";
     license = [ lib.licenses.gpl3Plus ];
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.atagen ];
     platforms = lib.platforms.linux;
   };
 }
