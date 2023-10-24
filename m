From: =?utf-8?q?Iv=C3=A1n_Villagrasa_P=C3=A9rez?= <56278092+ivvil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update all-packages.nix
Date: Tue, 24 Oct 2023 20:07:03 +0000
Message-ID: <263221.patch.7b9d9604e326@nixpkgs.nixlore.dev>
In-Reply-To: <263221@nixpkgs.nixlore.dev>
References: <263221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263221/commits/7b9d9604e32669449f2d2fde864293416eaff7d9
X-GitHub-Login: ivvil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57e37d652e91..f7c8d9429208 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42091,7 +42091,7 @@ with pkgs;
     buildGoModule = buildGo119Module; # build fails with 1.20
   };
 
-  code-maat = callPackage ../development/tools/code-maat { };
+  code-maat = callPackage ../development/tools/code-maat {};
 
   linux-wallpaperengine = callPackage ../applications/graphics/linux-wallpaperengine {};
 }
