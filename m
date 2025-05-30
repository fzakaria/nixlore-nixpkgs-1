From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/74] metis: adopt
Date: Fri, 30 May 2025 06:59:32 +0000
Message-ID: <412266.patch.683171a35333@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/683171a35333d83e6340a20c03aabc7d28e3dc02
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metis/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/metis/package.nix b/pkgs/by-name/me/metis/package.nix
index 22f1e51e273d..eb9896e4f71d 100644
--- a/pkgs/by-name/me/metis/package.nix
+++ b/pkgs/by-name/me/metis/package.nix
@@ -50,7 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Serial graph partitioning and fill-reducing matrix ordering";
     homepage = "https://github.com/KarypisLab/METIS";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ qbisi ];
+    maintainers = with lib.maintainers; [
+      qbisi
+      pandapip1
+    ];
     platforms = lib.platforms.all;
   };
 })
