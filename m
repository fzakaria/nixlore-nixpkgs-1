From: "Yuxuan Shui" <yshuiv7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabridge: build with wine stable
Date: Sun, 06 Apr 2025 18:45:40 +0000
Message-ID: <396625.patch.3e077a4e0a91@nixpkgs.nixlore.dev>
In-Reply-To: <396625@nixpkgs.nixlore.dev>
References: <396625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396625/commits/3e077a4e0a912ac272b7fdf3f5b0e3065ffc00d6
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #395533
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a56aec54d516..6d33ddc59627 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1254,7 +1254,7 @@ with pkgs;
   };
 
   yabridge = callPackage ../tools/audio/yabridge {
-    wine = wineWowPackages.staging;
+    wine = wineWowPackages.stable;
   };
 
   yabridgectl = callPackage ../tools/audio/yabridgectl {
