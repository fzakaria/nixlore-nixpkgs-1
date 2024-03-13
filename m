From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] electron: change default to 29.x
Date: Wed, 13 Mar 2024 18:27:07 +0000
Message-ID: <295672.patch.f5dc5df8d46a@nixpkgs.nixlore.dev>
In-Reply-To: <295672@nixpkgs.nixlore.dev>
References: <295672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295672/commits/f5dc5df8d46a5681a84684a6512851b2264a1d76
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff407e20f5ec..a8f559e942c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18300,7 +18300,7 @@ with pkgs;
   electron_27 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_27 then electron-source.electron_27 else electron_27-bin;
   electron_28 = if lib.meta.availableOn stdenv.hostPlatform electron-source.electron_28 then electron-source.electron_28 else electron_28-bin;
   electron_29 = electron-source.electron_29;
-  electron = electron_28;
+  electron = electron_29;
 
   autobuild = callPackage ../development/tools/misc/autobuild { };
 
