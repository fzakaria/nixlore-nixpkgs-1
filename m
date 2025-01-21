From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xe: add maintainer pbsds
Date: Tue, 21 Jan 2025 15:19:25 +0000
Message-ID: <375560.patch.edc39f12c588@nixpkgs.nixlore.dev>
In-Reply-To: <375560@nixpkgs.nixlore.dev>
References: <375560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375560/commits/edc39f12c5883c49bf44878c9e846676a5c478c9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xe/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xe/package.nix b/pkgs/by-name/xe/xe/package.nix
index a7cc1837290f..7e9ee62af433 100644
--- a/pkgs/by-name/xe/xe/package.nix
+++ b/pkgs/by-name/xe/xe/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/leahneukirchen/xe";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.pbsds ];
     mainProgram = "xe";
   };
 }
