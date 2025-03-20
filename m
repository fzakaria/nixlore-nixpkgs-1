From: "Logan Barnett" <logustus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nc4nix: allow Darwin builds
Date: Thu, 20 Mar 2025 20:23:49 +0000
Message-ID: <391654.patch.d84f8e3efc8a@nixpkgs.nixlore.dev>
In-Reply-To: <391654@nixpkgs.nixlore.dev>
References: <391654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391654/commits/d84f8e3efc8a5c61de81a2133fc6bfbd1d3f481e
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nc4nix` builds and runs on Darwin, so add it to the platforms list.
---
 pkgs/by-name/nc/nc4nix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nc/nc4nix/package.nix b/pkgs/by-name/nc/nc4nix/package.nix
index 7cf9d4f35e53..904d6582b94a 100644
--- a/pkgs/by-name/nc/nc4nix/package.nix
+++ b/pkgs/by-name/nc/nc4nix/package.nix
@@ -26,6 +26,6 @@ buildGoModule {
     homepage = "https://github.com/helsinki-systems/nc4nix";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ onny ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
